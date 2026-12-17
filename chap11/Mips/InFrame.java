package Mips;

/** 스택 프레임의 fp + offset 위치에 저장되는 변수 */
public class InFrame extends Access {
    public final int offset;

    public InFrame(int offset) {
        this.offset = offset;
    }

    public Tree.Exp exp(Tree.Exp framePtr) {
        return new Tree.MEM(new Tree.BINOP(Tree.BINOP.PLUS, framePtr, new Tree.CONST(offset)));
    }

    public String toString() {
        return "InFrame(" + offset + ")";
    }
}
