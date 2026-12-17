package RegAlloc;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import Assem.Instr;
import Assem.InstrList;
import Assem.OPER;
import Mips.Frame;
import Temp.Temp;
import Temp.TempList;

/**
 * 간단 레지스터 할당 (spill-all).
 *
 * - 기계 레지스터가 아닌 Temp 하나마다 스택 슬롯 하나 (fp-12, fp-16, ...)
 * - 명령어가 그 Temp 를 읽으면: 바로 앞에서 lw 로 $t8 / $t9 에 불러온다
 * - 명령어가 그 Temp 에 쓰면:   $t8 에 계산하게 한 뒤 바로 뒤에서 sw 로 저장한다
 *
 * 값이 항상 메모리에 있으므로 jal 이 $t 레지스터를 덮어써도, 재귀 호출이 있어도 안전하다.
 * 결과 명령어에는 기계 레지스터 Temp 만 남으므로 Frame.regNameMap() 으로 바로 format 할 수 있다.
 */
public class SimpleRegAlloc {

    public final InstrList instrs; // 할당이 끝난 명령어
    public final int frameSize;    // procEntryExit3 에 넘길 프레임 크기 (바이트)

    private final Map<Temp, Integer> slot = new LinkedHashMap<Temp, Integer>();
    private InstrList head, last;

    public SimpleRegAlloc(InstrList body) {
        for (InstrList l = body; l != null; l = l.tail)
            rewrite(l.head);
        instrs = head;
        frameSize = 8 + 4 * slot.size(); // $ra, 이전 $fp + 슬롯들
    }

    private void emit(Instr i) {
        if (last == null)
            head = last = new InstrList(i, null);
        else
            last = last.tail = new InstrList(i, null);
    }

    /** Temp 의 슬롯 오프셋 (처음 보면 새로 배정) */
    private int offsetOf(Temp t) {
        Integer off = slot.get(t);
        if (off == null) {
            off = Frame.FIRST_SLOT_OFFSET - 4 * slot.size();
            slot.put(t, off);
        }
        return off;
    }

    private void load(Temp reg, Temp t) { // lw reg, off($fp)
        emit(new OPER("lw `d0, " + offsetOf(t) + "(`s0)", L(reg), L(Frame.FP)));
    }

    private void store(Temp reg, Temp t) { // sw reg, off($fp)
        emit(new OPER("sw `s0, " + offsetOf(t) + "(`s1)", null, L(reg, L(Frame.FP))));
    }

    private void rewrite(Instr i) {
        if (i instanceof Assem.LABEL) {
            emit(i);

        } else if (i instanceof Assem.MOVE) {
            Assem.MOVE m = (Assem.MOVE) i;
            boolean dReg = Frame.isRegister(m.dst), sReg = Frame.isRegister(m.src);
            if (dReg && sReg) {
                emit(m);
            } else if (dReg) { // move $a0, t5 -> lw $a0, off($fp)
                load(m.dst, m.src);
            } else if (sReg) { // move t5, $v0 -> sw $v0, off($fp)
                store(m.src, m.dst);
            } else {           // move t5, t6 -> lw $t8 / sw $t8
                load(Frame.SCRATCH1, m.src);
                store(Frame.SCRATCH1, m.dst);
            }

        } else {
            // 일반 명령어: 소스는 $t8, $t9 로 불러오고, 목적지는 $t8 에 받은 뒤 저장
            Temp[] scratch = { Frame.SCRATCH1, Frame.SCRATCH2 };
            int used = 0;
            List<Temp> newSrc = new ArrayList<Temp>();
            for (TempList l = i.use(); l != null; l = l.tail) {
                Temp t = l.head;
                if (Frame.isRegister(t)) {
                    newSrc.add(t);
                    continue;
                }
                if (used == scratch.length)
                    throw new Error("too many spilled sources: " + i.assem);
                Temp r = scratch[used++];
                load(r, t);
                newSrc.add(r);
            }

            List<Temp> newDst = new ArrayList<Temp>();
            List<Temp> toStore = new ArrayList<Temp>();
            for (TempList l = i.def(); l != null; l = l.tail) {
                Temp t = l.head;
                if (Frame.isRegister(t)) {
                    newDst.add(t);
                    continue;
                }
                if (!toStore.isEmpty())
                    throw new Error("too many spilled destinations: " + i.assem);
                newDst.add(Frame.SCRATCH1);
                toStore.add(t);
            }

            Assem.Targets j = i.jumps();
            if (j == null)
                emit(new OPER(i.assem, toList(newDst), toList(newSrc)));
            else
                emit(new OPER(i.assem, toList(newDst), toList(newSrc), j.labels));
            for (Temp t : toStore)
                store(Frame.SCRATCH1, t);
        }
    }

    private static TempList L(Temp h) {
        return new TempList(h, null);
    }

    private static TempList L(Temp h, TempList t) {
        return new TempList(h, t);
    }

    private static TempList toList(List<Temp> ts) {
        TempList l = null;
        for (int k = ts.size() - 1; k >= 0; k--)
            l = new TempList(ts.get(k), l);
        return l;
    }
}
