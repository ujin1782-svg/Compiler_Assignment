package Mips;

/** 레지스터(임시 변수 Temp)에 저장되는 변수 */
public class InReg extends Access {
    public final Temp.Temp temp;

    public InReg(Temp.Temp temp) {
        this.temp = temp;
    }

    public Tree.Exp exp(Tree.Exp framePtr) {
        return new Tree.TEMP(temp);
    }

    public String toString() {
        return "InReg(" + temp + ")";
    }
}
