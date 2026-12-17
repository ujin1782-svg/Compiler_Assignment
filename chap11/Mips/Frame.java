package Mips;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import Temp.Label;
import Temp.Temp;
import Temp.TempList;
import Temp.TempMap;
import Util.BoolList;

/**
 * MIPS 용 스택 프레임 (교재 6장 Frame + 7장 procEntryExit1 + 9장 procEntryExit2/3).
 *
 * - static 멤버 : 기계 레지스터를 나타내는 특수 Temp, 런타임 함수 라벨
 * - 인스턴스 멤버: 메서드 하나의 이름, 형식 인자(Access) 목록, 지역 변수 배치
 */
public class Frame implements TempMap {

    // ---------------------------------------------------------------
    // 1. 기계 의존 상수
    // ---------------------------------------------------------------
    public static final int WORD_SIZE = 4;

    public static int wordSize() {
        return WORD_SIZE;
    }

    // ---------------------------------------------------------------
    // 2. 특수 레지스터 (각각을 하나의 Temp 로 표현한다)
    // ---------------------------------------------------------------
    public static final Temp ZERO = new Temp(); // $zero : 항상 0
    public static final Temp FP = new Temp(); // $fp : 프레임 포인터
    public static final Temp SP = new Temp(); // $sp : 스택 포인터
    public static final Temp RA = new Temp(); // $ra : 복귀 주소
    public static final Temp RV = new Temp(); // $v0 : 반환값
    public static final Temp RV2 = new Temp(); // $v1

    private static final Temp[] ARG_REGS = newTemps(4); // $a0 ~ $a3
    private static final Temp[] CALLEE_SAVES = newTemps(8); // $s0 ~ $s7
    private static final Temp[] CALLER_SAVES = newTemps(10); // $t0 ~ $t9

    private static final Map<Temp, String> REG_NAMES = new HashMap<Temp, String>();

    static {
        REG_NAMES.put(ZERO, "$zero");
        REG_NAMES.put(FP, "$fp");
        REG_NAMES.put(SP, "$sp");
        REG_NAMES.put(RA, "$ra");
        REG_NAMES.put(RV, "$v0");
        REG_NAMES.put(RV2, "$v1");
        for (int i = 0; i < ARG_REGS.length; i++)
            REG_NAMES.put(ARG_REGS[i], "$a" + i);
        for (int i = 0; i < CALLEE_SAVES.length; i++)
            REG_NAMES.put(CALLEE_SAVES[i], "$s" + i);
        for (int i = 0; i < CALLER_SAVES.length; i++)
            REG_NAMES.put(CALLER_SAVES[i], "$t" + i);
    }

    private static Temp[] newTemps(int n) {
        Temp[] ts = new Temp[n];
        for (int i = 0; i < n; i++)
            ts[i] = new Temp();
        return ts;
    }

    /** 레지스터 할당용 임시 레지스터 $t8, $t9 (한 명령어 안에서만 잠깐 쓴다) */
    public static final Temp SCRATCH1 = CALLER_SAVES[8];
    public static final Temp SCRATCH2 = CALLER_SAVES[9];

    /** t 가 실제 기계 레지스터를 나타내는 특수 Temp 인가? */
    public static boolean isRegister(Temp t) {
        return REG_NAMES.containsKey(t);
    }

    public static int numArgRegs() {
        return ARG_REGS.length;
    }

    public static Temp argReg(int i) {
        return ARG_REGS[i];
    }

    public static TempList callerSaves() {
        return toList(CALLER_SAVES);
    }

    public static TempList calleeSaves() {
        return toList(CALLEE_SAVES);
    }

    private static TempList toList(Temp[] ts) {
        TempList l = null;
        for (int i = ts.length - 1; i >= 0; i--)
            l = new TempList(ts[i], l);
        return l;
    }

    /** 특수 Temp -> "$sp" 같은 레지스터 이름, 일반 Temp -> null */
    public static TempMap regNameMap() {
        return new TempMap() {
            public String tempMap(Temp t) {
                return REG_NAMES.get(t);
            }
        };
    }

    public String tempMap(Temp t) {
        return REG_NAMES.get(t);
    }

    // ---------------------------------------------------------------
    // 3. 런타임 함수 라벨 (같은 이름의 Label 을 여러 번 만들지 않도록 하나씩만 둔다)
    // ---------------------------------------------------------------
    private static final Label PRINT = new Label("_print");
    private static final Label HEAP_ALLOC = new Label("_heapAlloc");
    private static final Label ALLOC_ARRAY = new Label("_allocArray");

    public static Label printLabel() {
        return PRINT;
    }

    public static Label heapAllocLabel() {
        return HEAP_ALLOC;
    }

    public static Label allocArrayLabel() {
        return ALLOC_ARRAY;
    }

    // ---------------------------------------------------------------
    // 4. 프레임 하나 (= 메서드 하나)
    // ---------------------------------------------------------------
    public final Label name;
    private final List<Access> formals = new ArrayList<Access>();
    private int localOffset = 0; // 다음 지역 슬롯: fp-4, fp-8, ...

    /**
     * @param name    프로시저 이름 (예: "Fac_ComputeFac")
     * @param escapes 형식 인자마다 escape 여부 (this 포함). MiniJava 에서는 모두 false.
     */
    public Frame(String name, BoolList escapes) {
        this.name = new Label(name);
        for (BoolList b = escapes; b != null; b = b.tail)
            formals.add(allocLocal(b.head));
    }

    public List<Access> getFormals() {
        return formals;
    }

    /** escape 하면 스택 슬롯(InFrame), 아니면 새 Temp(InReg) */
    public Access allocLocal(boolean escape) {
        if (escape) {
            localOffset -= WORD_SIZE;
            return new InFrame(localOffset);
        }
        return new InReg(new Temp());
    }

    /** i 번째 인자가 호출 시점에 실제로 들어 있는 위치 */
    private static Tree.Exp incomingArg(int i) {
        if (i < ARG_REGS.length)
            return new Tree.TEMP(ARG_REGS[i]); // $a0 ~ $a3
        return new Tree.MEM(new Tree.BINOP(Tree.BINOP.PLUS, // 5번째부터는 스택
                new Tree.TEMP(FP),
                new Tree.CONST((i - ARG_REGS.length) * WORD_SIZE)));
    }

    /**
     * 7장 procEntryExit1 : 함수 본문 앞뒤에
     * (1) view shift : 인자 레지스터/스택 -> 형식 인자의 Access 로 복사
     * (2) callee-save : $s0~$s7 을 새 Temp 에 저장했다가 끝에서 역순으로 복구
     * 를 붙인다.
     */
    public Tree.Stm procEntryExit1(Tree.Stm body) {
        List<Tree.Stm> prologue = new ArrayList<Tree.Stm>();
        List<Tree.Stm> epilogue = new ArrayList<Tree.Stm>();

        for (int i = 0; i < formals.size(); i++)
            prologue.add(new Tree.MOVE(formals.get(i).exp(new Tree.TEMP(FP)), incomingArg(i)));

        for (Temp reg : CALLEE_SAVES) {
            Temp saved = new Temp();
            prologue.add(new Tree.MOVE(new Tree.TEMP(saved), new Tree.TEMP(reg)));
            epilogue.add(0, new Tree.MOVE(new Tree.TEMP(reg), new Tree.TEMP(saved)));
        }

        List<Tree.Stm> all = new ArrayList<Tree.Stm>(prologue);
        all.add(body);
        all.addAll(epilogue);
        return seq(all);
    }

    /** 9장 procEntryExit2 : 함수 끝에서 살아 있어야 하는 레지스터를 알려주는 가짜 명령어(sink) */
    public Assem.InstrList procEntryExit2(Assem.InstrList body) {
        TempList sink = new TempList(ZERO, new TempList(RA, new TempList(SP,
                new TempList(RV, calleeSaves()))));
        Assem.Instr sinkInstr = new Assem.OPER("", null, sink);
        if (body == null)
            return new Assem.InstrList(sinkInstr, null);
        Assem.InstrList last = body;
        while (last.tail != null)
            last = last.tail;
        last.tail = new Assem.InstrList(sinkInstr, null);
        return body;
    }

    /** 9장 procEntryExit3 : 레지스터 할당 전이라 프레임 크기를 모르므로 scaffold 만 만든다. */
    public Proc procEntryExit3(Assem.InstrList body) {
        return new Proc("PROCEDURE " + name + "\n", body, "END " + name + "\n");
    }

    /**
     * 레지스터 할당 후의 procEntryExit3 : 실제 프롤로그/에필로그.
     *
     * fp+0, fp+4 ... : 5번째 이후 인자 (호출자가 둔 것)
     * fp-4 : 저장한 $ra
     * fp-8 : 이전 $fp
     * fp-12 ... : 레지스터 할당이 쓰는 슬롯
     * sp = fp - frameSize
     */
    public Proc procEntryExit3(Assem.InstrList body, int frameSize) {
        String prolog = name + ":\n"
                + "  sw $ra, -4($sp)\n"
                + "  sw $fp, -8($sp)\n"
                + "  move $fp, $sp\n"
                + "  addi $sp, $sp, -" + frameSize + "\n";
        String epilog = "  move $sp, $fp\n"
                + "  lw $ra, -4($fp)\n"
                + "  lw $fp, -8($fp)\n";
        if (name.toString().equals("main"))
            epilog += "  li $v0, 10\n  syscall\n"; // 프로그램 종료
        else
            epilog += "  jr $ra\n";
        return new Proc(prolog, body, epilog);
    }

    /** 프레임 맨 위(fp-4, fp-8)에 $ra 와 이전 $fp 를 둔 뒤, 첫 슬롯의 오프셋 */
    public static final int FIRST_SLOT_OFFSET = -12;

    /** MARS 용 런타임 루틴 (syscall 1 = print_int, 11 = print_char, 9 = sbrk) */
    public static String runtime() {
        return "_print:\n"
                + "  li $v0, 1\n  syscall\n"
                + "  li $a0, 10\n  li $v0, 11\n  syscall\n"
                + "  jr $ra\n"
                + "_heapAlloc:\n"
                + "  li $v0, 9\n  syscall\n"
                + "  jr $ra\n"
                + "_allocArray:\n"
                + "  move $t0, $a0\n"
                + "  addi $a0, $a0, 1\n"
                + "  sll $a0, $a0, 2\n"
                + "  li $v0, 9\n  syscall\n"
                + "  sw $t0, 0($v0)\n"
                + "  jr $ra\n";
    }

    /** 문장 리스트 -> 오른쪽으로 중첩된 SEQ */
    private static Tree.Stm seq(List<Tree.Stm> stms) {
        if (stms.isEmpty())
            return new Tree.EXPSTM(new Tree.CONST(0));
        Tree.Stm result = stms.get(stms.size() - 1);
        for (int i = stms.size() - 2; i >= 0; i--)
            result = new Tree.SEQ(stms.get(i), result);
        return result;
    }
}