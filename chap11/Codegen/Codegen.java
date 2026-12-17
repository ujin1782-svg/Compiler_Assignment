package Codegen;

import java.util.ArrayList;
import java.util.List;

import Assem.Instr;
import Assem.InstrList;
import Assem.OPER;
import Mips.Frame;
import Temp.Label;
import Temp.LabelList;
import Temp.Temp;
import Temp.TempList;

/**
 * 9장: Maximal Munch 방식의 MIPS 명령어 선택기.
 *
 * - 입력 : Canon 으로 정규화 + TraceSchedule 을 거친 Tree.StmList
 *         (SEQ/ESEQ 없음, CALL 은 EXP(CALL) 또는 MOVE(TEMP, CALL) 에만 나타남)
 * - 출력 : Assem.InstrList (레지스터 할당 전이므로 피연산자는 Temp)
 *
 * Tree 와 Assem 에 LABEL, MOVE 라는 같은 이름의 클래스가 있으므로
 * 항상 Tree.LABEL / Assem.LABEL 처럼 패키지 이름을 붙여 쓴다.
 */
public class Codegen {

    private final Frame frame;
    private InstrList head, last;

    public Codegen(Frame frame) {
        this.frame = frame;
    }

    // -----------------------------------------------------------------
    // 진입점
    // -----------------------------------------------------------------
    public InstrList codegen(Tree.StmList stms) {
        head = last = null;
        for (Tree.StmList l = stms; l != null; l = l.tail)
            munchStm(l.head);
        InstrList result = head;
        head = last = null;
        return result;
    }

    /** 만든 명령어를 리스트 끝에 붙인다. */
    private void emit(Instr inst) {
        if (last == null)
            head = last = new InstrList(inst, null);
        else
            last = last.tail = new InstrList(inst, null);
    }

    private static TempList L(Temp h, TempList t) {
        return new TempList(h, t);
    }

    private static TempList L(Temp h) {
        return new TempList(h, null);
    }

    // -----------------------------------------------------------------
    // 문장
    // -----------------------------------------------------------------
    private void munchStm(Tree.Stm s) {
        if (s instanceof Tree.SEQ) { // Canon 이후엔 없어야 하지만 방어적으로
            munchStm(((Tree.SEQ) s).left);
            munchStm(((Tree.SEQ) s).right);

        } else if (s instanceof Tree.LABEL) { // L1:
            Label lab = ((Tree.LABEL) s).label;
            emit(new Assem.LABEL(lab.toString() + ":", lab));

        } else if (s instanceof Tree.JUMP) { // j L / jr r
            Tree.JUMP j = (Tree.JUMP) s;
            if (j.exp instanceof Tree.NAME) {
                emit(new OPER("j `j0", null, null, j.targets));
            } else {
                Temp t = munchExp(j.exp);
                emit(new OPER("jr `s0", null, L(t), j.targets));
            }

        } else if (s instanceof Tree.CJUMP) { // beq/bne/blt ... (false 쪽은 바로 다음에 오므로 fall-through)
            Tree.CJUMP c = (Tree.CJUMP) s;
            Temp a = munchExp(c.left);
            Temp b = isConst(c.right, 0) ? Frame.ZERO : munchExp(c.right); // x != 0 -> bne x, $zero
            emit(new OPER(branchOp(c.relop) + " `s0, `s1, `j0", null, L(a, L(b)),
                    new LabelList(c.iftrue, new LabelList(c.iffalse, null))));

        } else if (s instanceof Tree.MOVE) {
            munchMove((Tree.MOVE) s);

        } else if (s instanceof Tree.EXPSTM) {
            Tree.Exp e = ((Tree.EXPSTM) s).exp;
            if (e instanceof Tree.CALL)
                munchCall((Tree.CALL) e, null); // 반환값 버림
            else
                munchExp(e);

        } else {
            throw new Error("Unsupported Stm in Codegen: " + s.getClass());
        }
    }

    private void munchMove(Tree.MOVE m) {
        if (m.dst instanceof Tree.MEM) {
            // MOVE(MEM(addr), e) -> sw e, off(base)
            Addr a = munchAddr(((Tree.MEM) m.dst).exp);
            Temp v = munchExp(m.src);
            emit(new OPER("sw `s0, " + a.off + "(`s1)", null, L(v, L(a.base))));

        } else if (m.dst instanceof Tree.TEMP) {
            Temp d = ((Tree.TEMP) m.dst).temp;
            if (m.src instanceof Tree.CALL) { // MOVE(TEMP d, CALL)
                munchCall((Tree.CALL) m.src, d);
            } else if (m.src instanceof Tree.CONST) { // MOVE(TEMP d, CONST k) -> li
                emit(new OPER("li `d0, " + ((Tree.CONST) m.src).value, L(d), null));
            } else if (m.src instanceof Tree.MEM) { // MOVE(TEMP d, MEM(addr)) -> lw
                Addr a = munchAddr(((Tree.MEM) m.src).exp);
                emit(new OPER("lw `d0, " + a.off + "(`s0)", L(d), L(a.base)));
            } else { // MOVE(TEMP d, e) -> move
                Temp v = munchExp(m.src);
                emit(new Assem.MOVE("move `d0, `s0", d, v));
            }

        } else {
            throw new Error("Bad MOVE destination in Codegen: " + m.dst.getClass());
        }
    }

    // -----------------------------------------------------------------
    // 식 : 명령어를 만들고, 결과가 들어 있는 Temp 를 돌려준다
    // -----------------------------------------------------------------
    private Temp munchExp(Tree.Exp e) {
        if (e instanceof Tree.TEMP) {
            return ((Tree.TEMP) e).temp;

        } else if (e instanceof Tree.CONST) {
            Temp t = new Temp();
            emit(new OPER("li `d0, " + ((Tree.CONST) e).value, L(t), null));
            return t;

        } else if (e instanceof Tree.NAME) {
            Temp t = new Temp();
            emit(new OPER("la `d0, " + ((Tree.NAME) e).label, L(t), null));
            return t;

        } else if (e instanceof Tree.MEM) {
            Addr a = munchAddr(((Tree.MEM) e).exp);
            Temp t = new Temp();
            emit(new OPER("lw `d0, " + a.off + "(`s0)", L(t), L(a.base)));
            return t;

        } else if (e instanceof Tree.BINOP) {
            return munchBinop((Tree.BINOP) e);

        } else if (e instanceof Tree.CALL) {
            return munchCall((Tree.CALL) e, new Temp());

        } else if (e instanceof Tree.ESEQ) { // Canon 이후엔 없어야 하지만 방어적으로
            munchStm(((Tree.ESEQ) e).stm);
            return munchExp(((Tree.ESEQ) e).exp);

        } else {
            throw new Error("Unsupported Exp in Codegen: " + e.getClass());
        }
    }

    private Temp munchBinop(Tree.BINOP b) {
        Temp t = new Temp();
        // 큰 타일 먼저: e + k, k + e, e - k -> addi
        if (b.binop == Tree.BINOP.PLUS && b.right instanceof Tree.CONST) {
            emit(new OPER("addi `d0, `s0, " + ((Tree.CONST) b.right).value, L(t),
                    L(munchExp(b.left))));
            return t;
        }
        if (b.binop == Tree.BINOP.PLUS && b.left instanceof Tree.CONST) {
            emit(new OPER("addi `d0, `s0, " + ((Tree.CONST) b.left).value, L(t),
                    L(munchExp(b.right))));
            return t;
        }
        if (b.binop == Tree.BINOP.MINUS && b.right instanceof Tree.CONST) {
            emit(new OPER("addi `d0, `s0, " + (-((Tree.CONST) b.right).value),
                    L(t), L(munchExp(b.left))));
            return t;
        }
        // 일반 타일: op d, s0, s1
        Temp a = munchExp(b.left);
        Temp c = munchExp(b.right);
        emit(new OPER(binopName(b.binop) + " `d0, `s0, `s1", L(t), L(a, L(c))));
        return t;
    }

    // -----------------------------------------------------------------
    // 주소 타일: MEM(e + k), MEM(k + e), MEM(e) -> k(base)
    // -----------------------------------------------------------------
    private static class Addr {
        final Temp base;
        final int off;

        Addr(Temp b, int o) {
            base = b;
            off = o;
        }
    }

    private Addr munchAddr(Tree.Exp e) {
        if (e instanceof Tree.BINOP && ((Tree.BINOP) e).binop == Tree.BINOP.PLUS) {
            Tree.BINOP b = (Tree.BINOP) e;
            if (b.right instanceof Tree.CONST)
                return new Addr(munchExp(b.left), ((Tree.CONST) b.right).value);
            if (b.left instanceof Tree.CONST)
                return new Addr(munchExp(b.right), ((Tree.CONST) b.left).value);
        }
        if (e instanceof Tree.CONST)
            return new Addr(Frame.ZERO, ((Tree.CONST) e).value);
        return new Addr(munchExp(e), 0);
    }

    // -----------------------------------------------------------------
    // 함수 호출: 인자 계산 -> $a0~$a3 / 스택 -> jal -> (결과를 resOpt 로)
    // -----------------------------------------------------------------
    private Temp munchCall(Tree.CALL call, Temp resOpt) {
        // 1. 인자를 모두 Temp 로 계산
        List<Temp> argTemps = new ArrayList<Temp>();
        for (Tree.ExpList a = call.args; a != null; a = a.tail)
            argTemps.add(munchExp(a.head));

        int regArgs = Math.min(argTemps.size(), Frame.numArgRegs());
        int stackArgs = argTemps.size() - regArgs;
        int stackAdjustment = stackArgs * Frame.wordSize();

        // 2. 5번째 인자부터는 스택에 둔다
        if (stackAdjustment > 0)
            emit(new OPER("addi `d0, `s0, -" + stackAdjustment, L(Frame.SP), L(Frame.SP)));
        for (int i = 0; i < regArgs; i++)
            emit(new Assem.MOVE("move `d0, `s0", Frame.argReg(i), argTemps.get(i)));
        for (int i = 0; i < stackArgs; i++)
            emit(new OPER("sw `s0, " + (i * Frame.wordSize()) + "(`s1)", null,
                    L(argTemps.get(regArgs + i), L(Frame.SP))));

        // 3. 호출이 값을 바꿀 수 있는 레지스터(calldefs)와 호출이 읽는 레지스터(uses)
        TempList callDefs = Frame.callerSaves();
        for (int i = Frame.numArgRegs() - 1; i >= 0; i--)
            callDefs = L(Frame.argReg(i), callDefs);
        callDefs = L(Frame.RV2, callDefs);
        callDefs = L(Frame.RV, callDefs);
        callDefs = L(Frame.RA, callDefs);

        TempList callUses = null;
        for (int i = regArgs - 1; i >= 0; i--)
            callUses = L(Frame.argReg(i), callUses);

        // 4. 호출
        if (call.func instanceof Tree.NAME) {
            emit(new OPER("jal " + ((Tree.NAME) call.func).label, callDefs, callUses));
        } else {
            Temp f = munchExp(call.func);
            emit(new OPER("jalr `s0", callDefs, L(f, callUses)));
        }

        // 5. 스택 원상 복구, 반환값 꺼내기
        if (stackAdjustment > 0)
            emit(new OPER("addi `d0, `s0, " + stackAdjustment, L(Frame.SP), L(Frame.SP)));
        if (resOpt != null) {
            emit(new Assem.MOVE("move `d0, `s0", resOpt, Frame.RV));
            return resOpt;
        }
        return null;
    }

    // -----------------------------------------------------------------
    // 연산자 이름
    // -----------------------------------------------------------------
    private static boolean isConst(Tree.Exp e, int v) {
        return e instanceof Tree.CONST && ((Tree.CONST) e).value == v;
    }

    private static String binopName(int op) {
        switch (op) {
            case Tree.BINOP.PLUS:    return "add";
            case Tree.BINOP.MINUS:   return "sub";
            case Tree.BINOP.MUL:     return "mul";
            case Tree.BINOP.DIV:     return "div";
            case Tree.BINOP.AND:     return "and";
            case Tree.BINOP.OR:      return "or";
            case Tree.BINOP.XOR:     return "xor";
            case Tree.BINOP.LSHIFT:  return "sllv";
            case Tree.BINOP.RSHIFT:  return "srlv";
            case Tree.BINOP.ARSHIFT: return "srav";
            default:
                throw new Error("unknown binop " + op);
        }
    }

    private static String branchOp(int rel) {
        switch (rel) {
            case Tree.CJUMP.EQ:  return "beq";
            case Tree.CJUMP.NE:  return "bne";
            case Tree.CJUMP.LT:  return "blt";
            case Tree.CJUMP.GT:  return "bgt";
            case Tree.CJUMP.LE:  return "ble";
            case Tree.CJUMP.GE:  return "bge";
            case Tree.CJUMP.ULT: return "bltu";
            case Tree.CJUMP.ULE: return "bleu";
            case Tree.CJUMP.UGT: return "bgtu";
            case Tree.CJUMP.UGE: return "bgeu";
            default:
                throw new Error("unknown relop " + rel);
        }
    }
}
