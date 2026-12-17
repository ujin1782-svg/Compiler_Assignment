package Mips;

/** procEntryExit3 의 결과: 프롤로그 문자열 + 명령어 목록 + 에필로그 문자열 */
public class Proc {
    public final String prolog;
    public final Assem.InstrList body;
    public final String epilog;

    public Proc(String prolog, Assem.InstrList body, String epilog) {
        this.prolog = prolog;
        this.body = body;
        this.epilog = epilog;
    }
}