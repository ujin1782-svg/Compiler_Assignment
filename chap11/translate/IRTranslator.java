package translate;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import Tree.*; // Exp, Stm, MOVE, CJUMP ... (Tree IR)
import Temp.Temp;
import Temp.Label;
import Mips.Frame;
import Mips.Access;
import Mips.InReg;
import Util.BoolList;
import symbol.ClassInfo;
import symbol.MethodInfo;
import symbol.SymbolTable;
import visitor.Visitor;

/**
 * 7장: MiniJava AST -> Tree IR 변환기.
 *
 * - AST 쪽 클래스는 이름이 Tree 쪽과 겹치므로(Exp, ExpList, Print ...)
 *   항상 syntaxtree.XXX 처럼 전체 이름으로 쓴다.
 * - 이름만 쓴 Exp, Stm, MOVE ... 는 모두 Tree 패키지의 클래스이다.
 * - 각 visit 메서드는 결과를 resultExp(식) 또는 resultStm(문장)에 담는다.
 */
public class IRTranslator implements Visitor {

    public static boolean DEBUG = false;

    /** 프로시저 하나의 번역 결과 (이름, 프레임, 본문 IR) */
    public static class ProcedureIR {
        public final String name;
        public final Frame frame;
        public final Stm body;

        public ProcedureIR(String name, Frame frame, Stm body) {
            this.name = name;
            this.frame = frame;
            this.body = body;
        }
    }

    private static final int W = Frame.WORD_SIZE;

    private final SymbolTable table; // 타입 검사 단계에서 만든 심볼 테이블
    private final List<ProcedureIR> procedures = new ArrayList<ProcedureIR>();

    // 클래스 레이아웃: 클래스 이름 -> (필드 이름 -> 오프셋), 필드 개수
    private final Map<String, Map<String, Integer>> fieldOffsets = new HashMap<String, Map<String, Integer>>();
    private final Map<String, Integer> fieldCount = new HashMap<String, Integer>();

    // 지금 번역 중인 위치
    private String currentClassName;
    private ClassInfo currentClass;
    private MethodInfo currentMethod;
    private Map<String, Temp> env; // 지역변수/매개변수/this -> Temp

    // visit 결과를 돌려받는 통로
    private Exp resultExp;
    private Stm resultStm;

    public IRTranslator(SymbolTable table) {
        this.table = table;
    }

    /** 프로그램 전체를 프로시저 단위 IR 목록으로 번역한다. */
    public List<ProcedureIR> translate(syntaxtree.Program root) {
        procedures.clear();
        root.accept(this);
        return new ArrayList<ProcedureIR>(procedures);
    }

    // =================================================================
    // 작은 도우미 함수들
    // =================================================================
    private Exp exp(syntaxtree.Exp e) {
        e.accept(this);
        return resultExp;
    }

    private Stm stm(syntaxtree.Statement s) {
        s.accept(this);
        return resultStm;
    }

    private static Exp bin(int op, Exp l, Exp r) {
        return new BINOP(op, l, r);
    }

    private static Exp konst(int n) {
        return new CONST(n);
    }

    /** 문장 여러 개 -> 오른쪽으로 중첩된 SEQ. 비어 있으면 아무것도 안 하는 EXP(CONST 0). */
    private static Stm seq(Stm... stms) {
        List<Stm> list = new ArrayList<Stm>();
        for (Stm s : stms)
            if (s != null)
                list.add(s);
        return seq(list);
    }

    private static Stm seq(List<Stm> stms) {
        if (stms.isEmpty())
            return new EXPSTM(konst(0));
        Stm result = stms.get(stms.size() - 1);
        for (int i = stms.size() - 2; i >= 0; i--)
            result = new SEQ(stms.get(i), result);
        return result;
    }

    /** 배열 원소 a[i] 의 주소 = a + 4 + i*4 (a+0 에는 길이가 들어 있다) */
    private static Exp elementAddr(Exp base, Exp index) {
        return bin(BINOP.PLUS, base, bin(BINOP.PLUS, konst(W), bin(BINOP.MUL, index, konst(W))));
    }

    /** this 를 담고 있는 Temp 식 */
    private Exp thisExp() {
        Temp t = env.get("this");
        if (t == null)
            throw new Error("'this' is not available in " + currentClassName);
        return new TEMP(t);
    }

    /**
     * 변수 이름 -> 그 변수를 나타내는 Tree 식 (읽기/쓰기 둘 다에 쓴다)
     * 지역 변수/매개변수 : TEMP(t)
     * 필드               : MEM(this + offset)
     */
    private Exp varExp(String name) {
        Temp t = env.get(name);
        if (t != null)
            return new TEMP(t);
        Integer off = fieldOffsets.get(currentClassName).get(name);
        if (off == null)
            throw new Error("Unknown variable " + name + " in " + currentClassName);
        return new MEM(bin(BINOP.PLUS, thisExp(), konst(off)));
    }

    private static Temp tempOf(Access a) {
        if (a instanceof InReg)
            return ((InReg) a).temp;
        throw new Error("MiniJava 에서는 escape 하는 변수가 없으므로 InReg 만 나와야 한다: " + a);
    }

    // =================================================================
    // 클래스 레이아웃 계산 (부모 필드가 먼저, 그 다음 자기 필드)
    // =================================================================
    private void preScanClassLayouts(syntaxtree.Program n) {
        Map<String, List<String>> ownFields = new HashMap<String, List<String>>();
        Map<String, String> parent = new HashMap<String, String>();

        for (int i = 0; i < n.cl.size(); i++) {
            syntaxtree.ClassDecl cd = n.cl.elementAt(i);
            String name;
            syntaxtree.VarDeclList vl;
            if (cd instanceof syntaxtree.ClassDeclExtends) {
                syntaxtree.ClassDeclExtends c = (syntaxtree.ClassDeclExtends) cd;
                name = c.i.s;
                vl = c.vl;
                parent.put(name, c.j.s);
            } else {
                syntaxtree.ClassDeclSimple c = (syntaxtree.ClassDeclSimple) cd;
                name = c.i.s;
                vl = c.vl;
            }
            List<String> fields = new ArrayList<String>();
            for (int j = 0; j < vl.size(); j++)
                fields.add(vl.elementAt(j).i.s);
            ownFields.put(name, fields);
        }

        fieldOffsets.put(n.m.i1.s, new HashMap<String, Integer>()); // 메인 클래스: 필드 없음
        fieldCount.put(n.m.i1.s, 0);
        for (String c : ownFields.keySet())
            layoutOf(c, ownFields, parent, new HashSet<String>());
    }

    private List<String> layoutOf(String c, Map<String, List<String>> own,
            Map<String, String> parent, Set<String> visiting) {
        List<String> all = new ArrayList<String>();
        String p = parent.get(c);
        if (p != null && own.containsKey(p) && visiting.add(c))
            all.addAll(layoutOf(p, own, parent, visiting));
        all.addAll(own.get(c));

        Map<String, Integer> offs = new HashMap<String, Integer>();
        for (int i = 0; i < all.size(); i++)
            offs.put(all.get(i), i * W); // 같은 이름이면 자식 필드가 이긴다
        fieldOffsets.put(c, offs);
        fieldCount.put(c, all.size());
        return all;
    }

    // =================================================================
    // 메서드 호출 대상 찾기 (정적 디스패치)
    // =================================================================
    /** 수신 객체 식의 정적 클래스 이름 (모르면 null) */
    private String receiverClassOf(syntaxtree.Exp e) {
        if (e instanceof syntaxtree.This)
            return currentClassName;
        if (e instanceof syntaxtree.NewObject)
            return ((syntaxtree.NewObject) e).i.s;
        if (e instanceof syntaxtree.IdentifierExp) {
            syntaxtree.Type t = table.lookupVar(currentClass, currentMethod,
                    ((syntaxtree.IdentifierExp) e).s);
            return (t instanceof syntaxtree.IdentifierType) ? ((syntaxtree.IdentifierType) t).s : null;
        }
        if (e instanceof syntaxtree.Call) {
            syntaxtree.Call c = (syntaxtree.Call) e;
            String cls = receiverClassOf(c.e);
            if (cls == null)
                return null;
            MethodInfo m = table.lookupMethod(cls, c.i.s);
            if (m != null && m.getReturnType() instanceof syntaxtree.IdentifierType)
                return ((syntaxtree.IdentifierType) m.getReturnType()).s;
        }
        return null;
    }

    /** 메서드를 실제로 선언한 클래스를 찾아 "클래스_메서드" 라벨 이름을 만든다 (상속된 메서드 대응) */
    private String methodLabel(String cls, String method) {
        Set<String> seen = new HashSet<String>();
        for (String c = cls; c != null && seen.add(c);) {
            ClassInfo ci = table.getClass(c);
            if (ci == null)
                break;
            if (ci.getMethod(method) != null)
                return c + "_" + method;
            c = ci.getParent();
        }
        return cls + "_" + method;
    }

    // =================================================================
    // 프로그램 / 클래스 / 메서드
    // =================================================================
    public void visit(syntaxtree.Program n) {
        preScanClassLayouts(n);
        n.m.accept(this);
        for (int i = 0; i < n.cl.size(); i++)
            n.cl.elementAt(i).accept(this);
    }

    public void visit(syntaxtree.MainClass n) {
        currentClassName = n.i1.s;
        currentClass = table.getClass(currentClassName);
        currentMethod = null;
        env = new HashMap<String, Temp>();

        Frame frame = new Frame("main", null); // main 은 형식 인자가 없다
        Stm body = stm(n.s);
        procedures.add(new ProcedureIR("main", frame, frame.procEntryExit1(body)));
    }

    public void visit(syntaxtree.ClassDeclSimple n) {
        currentClassName = n.i.s;
        currentClass = table.getClass(currentClassName);
        for (int i = 0; i < n.ml.size(); i++)
            n.ml.elementAt(i).accept(this);
    }

    public void visit(syntaxtree.ClassDeclExtends n) {
        currentClassName = n.i.s;
        currentClass = table.getClass(currentClassName);
        for (int i = 0; i < n.ml.size(); i++)
            n.ml.elementAt(i).accept(this);
    }

    public void visit(syntaxtree.MethodDecl n) {
        currentMethod = currentClass.getMethod(n.i.s);
        env = new HashMap<String, Temp>();

        // 형식 인자 = this + 선언된 매개변수. MiniJava 는 escape 가 없으므로 모두 false.
        BoolList escapes = null;
        for (int j = 0; j <= n.fl.size(); j++)
            escapes = new BoolList(false, escapes);

        String label = methodLabel(currentClassName, n.i.s);
        Frame frame = new Frame(label, escapes);
        List<Access> formals = frame.getFormals();

        env.put("this", tempOf(formals.get(0)));
        for (int j = 0; j < n.fl.size(); j++)
            env.put(n.fl.elementAt(j).i.s, tempOf(formals.get(j + 1)));
        for (int j = 0; j < n.vl.size(); j++)
            env.put(n.vl.elementAt(j).i.s, tempOf(frame.allocLocal(false)));

        List<Stm> stms = new ArrayList<Stm>();
        for (int j = 0; j < n.sl.size(); j++)
            stms.add(stm(n.sl.elementAt(j)));
        stms.add(new MOVE(new TEMP(Frame.RV), exp(n.e))); // return e -> $v0 <- e

        procedures.add(new ProcedureIR(label, frame, frame.procEntryExit1(seq(stms))));

        if (DEBUG) {
            System.out.println("Method: " + label);
            for (int i = 0; i < formals.size(); i++)
                System.out.println("  formal " + i + " (" + (i == 0 ? "this" : n.fl.elementAt(i - 1).i.s)
                        + "): " + formals.get(i));
        }
    }

    // 선언/타입 노드는 IR 을 만들지 않는다
    public void visit(syntaxtree.VarDecl n) {}
    public void visit(syntaxtree.Formal n) {}
    public void visit(syntaxtree.IntArrayType n) {}
    public void visit(syntaxtree.BooleanType n) {}
    public void visit(syntaxtree.IntegerType n) {}
    public void visit(syntaxtree.IdentifierType n) {}
    public void visit(syntaxtree.Identifier n) {}

    // =================================================================
    // 문장 (결과는 resultStm)
    // =================================================================
    public void visit(syntaxtree.Block n) {
        List<Stm> stms = new ArrayList<Stm>();
        for (int i = 0; i < n.sl.size(); i++)
            stms.add(stm(n.sl.elementAt(i)));
        resultStm = seq(stms);
    }

    // if (e) s1 else s2
    public void visit(syntaxtree.If n) {
        Exp cond = exp(n.e);
        Stm s1 = stm(n.s1);
        Stm s2 = stm(n.s2);
        Label lt = new Label(), lf = new Label(), le = new Label();
        resultStm = seq(
                new CJUMP(CJUMP.NE, cond, konst(0), lt, lf),
                new LABEL(lt), s1, new JUMP(le),
                new LABEL(lf), s2,
                new LABEL(le));
    }

    // while (e) s
    public void visit(syntaxtree.While n) {
        Exp cond = exp(n.e);
        Stm body = stm(n.s);
        Label test = new Label(), lbody = new Label(), done = new Label();
        resultStm = seq(
                new LABEL(test),
                new CJUMP(CJUMP.NE, cond, konst(0), lbody, done),
                new LABEL(lbody), body, new JUMP(test),
                new LABEL(done));
    }

    // System.out.println(e) -> EXP(CALL(NAME _print, [e]))
    public void visit(syntaxtree.Print n) {
        Exp e = exp(n.e);
        resultStm = new EXPSTM(new CALL(new NAME(Frame.printLabel()), new ExpList(e, null)));
    }

    // x = e
    public void visit(syntaxtree.Assign n) {
        Exp rhs = exp(n.e);
        resultStm = new MOVE(varExp(n.i.s), rhs);
    }

    // a[i] = v -> MOVE(MEM(a + 4 + i*4), v)
    public void visit(syntaxtree.ArrayAssign n) {
        Exp idx = exp(n.e1);
        Exp val = exp(n.e2);
        resultStm = new MOVE(new MEM(elementAddr(varExp(n.i.s), idx)), val);
    }

    // =================================================================
    // 식 (결과는 resultExp)
    // =================================================================
    // e1 && e2 -> BINOP(AND, e1, e2) (명세대로 비트 AND. 단락 평가 아님)
    public void visit(syntaxtree.And n) {
        Exp a = exp(n.e1);
        Exp b = exp(n.e2);
        resultExp = bin(BINOP.AND, a, b);
    }

    // e1 < e2 -> ESEQ(t:=0; if e1<e2 then t:=1, TEMP t)
    public void visit(syntaxtree.LessThan n) {
        Exp a = exp(n.e1);
        Exp b = exp(n.e2);
        Temp t = new Temp();
        Label lt = new Label(), lf = new Label(), le = new Label();
        Stm s = seq(
                new MOVE(new TEMP(t), konst(0)),
                new CJUMP(CJUMP.LT, a, b, lt, lf),
                new LABEL(lt), new MOVE(new TEMP(t), konst(1)), new JUMP(le),
                new LABEL(lf),
                new LABEL(le));
        resultExp = new ESEQ(s, new TEMP(t));
    }

    public void visit(syntaxtree.Plus n) {
        Exp a = exp(n.e1);
        Exp b = exp(n.e2);
        resultExp = bin(BINOP.PLUS, a, b);
    }

    public void visit(syntaxtree.Minus n) {
        Exp a = exp(n.e1);
        Exp b = exp(n.e2);
        resultExp = bin(BINOP.MINUS, a, b);
    }

    public void visit(syntaxtree.Times n) {
        Exp a = exp(n.e1);
        Exp b = exp(n.e2);
        resultExp = bin(BINOP.MUL, a, b);
    }

    // a[i] -> MEM(a + 4 + i*4)
    public void visit(syntaxtree.ArrayLookup n) {
        Exp base = exp(n.e1);
        Exp idx = exp(n.e2);
        resultExp = new MEM(elementAddr(base, idx));
    }

    // a.length -> MEM(a)
    public void visit(syntaxtree.ArrayLength n) {
        resultExp = new MEM(exp(n.e));
    }

    // e.m(a1..an) -> CALL(NAME C_m, [e, a1, ..., an])
    public void visit(syntaxtree.Call n) {
        String recvClass = receiverClassOf(n.e);
        Exp recv = exp(n.e);

        List<Exp> args = new ArrayList<Exp>();
        args.add(recv);
        for (int i = 0; i < n.el.size(); i++)
            args.add(exp(n.el.elementAt(i)));
        ExpList argList = null;
        for (int i = args.size() - 1; i >= 0; i--)
            argList = new ExpList(args.get(i), argList);

        if (recvClass == null)
            System.err.println("Warning: cannot resolve receiver class of ." + n.i.s + "()");
        String callName = (recvClass != null) ? methodLabel(recvClass, n.i.s) : n.i.s;
        resultExp = new CALL(new NAME(new Label(callName)), argList);
    }

    public void visit(syntaxtree.IntegerLiteral n) { resultExp = konst(n.i); }
    public void visit(syntaxtree.True n)           { resultExp = konst(1); }
    public void visit(syntaxtree.False n)          { resultExp = konst(0); }
    public void visit(syntaxtree.IdentifierExp n)  { resultExp = varExp(n.s); }
    public void visit(syntaxtree.This n)           { resultExp = thisExp(); }

    // new int[e] -> ESEQ(MOVE(t, CALL(_allocArray, [e])), TEMP t)
    public void visit(syntaxtree.NewArray n) {
        Exp size = exp(n.e);
        Temp t = new Temp();
        Stm s = new MOVE(new TEMP(t),
                new CALL(new NAME(Frame.allocArrayLabel()), new ExpList(size, null)));
        resultExp = new ESEQ(s, new TEMP(t));
    }

    // new C() -> ESEQ(t := _heapAlloc(size); 각 필드 := 0, TEMP t)
    public void visit(syntaxtree.NewObject n) {
        String cname = n.i.s;
        Integer count = fieldCount.get(cname);
        int fcount = (count == null) ? 0 : count;
        Temp t = new Temp();

        List<Stm> stms = new ArrayList<Stm>();
        stms.add(new MOVE(new TEMP(t),
                new CALL(new NAME(Frame.heapAllocLabel()), new ExpList(konst(fcount * W), null))));
        for (int i = 0; i < fcount; i++)
            stms.add(new MOVE(new MEM(bin(BINOP.PLUS, new TEMP(t), konst(i * W))), konst(0)));
        resultExp = new ESEQ(seq(stms), new TEMP(t));
    }

    // !e -> e XOR 1
    public void visit(syntaxtree.Not n) {
        resultExp = bin(BINOP.XOR, exp(n.e), konst(1));
    }
}
