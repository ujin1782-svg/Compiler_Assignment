import java.io.PrintStream;
import java.util.ArrayList;
import java.util.List;

import syntaxtree.Program;
import symbol.ErrorMsg;
import symbol.SymbolTable;
import visitor.BuildSymbolTableVisitor;
import visitor.TypeCheckVisitor;
import translate.IRTranslator;
import Mips.Frame;

/**
 * MiniJava -> MIPS 컴파일러 (MARS 시뮬레이터용 .s 생성)
 *   파싱 -> 타입 검사 -> [7장] Tree IR -> [8장] Canon/BasicBlocks/Trace
 *        -> [9장] 명령어 선택 -> 간단 레지스터 할당 -> 프롤로그/에필로그 + 런타임
 *
 * 사용법:
 *   java CompilerMain programs/Factorial.java out/Factorial.s      (.s 파일로 저장)
 *   java CompilerMain programs/Factorial.java                      (.s 를 화면에 출력)
 *   java CompilerMain -v programs/Factorial.java out/Factorial.s   (단계별 중간 결과도 화면에 출력)
 */
public class CompilerMain {

    static boolean verbose = false;

    public static void main(String[] args) {
        List<String> rest = new ArrayList<String>();
        for (String a : args) {
            if (a.equals("-v"))
                verbose = true;
            else
                rest.add(a);
        }
        if (rest.isEmpty()) {
            System.out.println("usage: java CompilerMain [-v] <file.java> [out.s]");
            return;
        }
        try {
            if (rest.size() == 1) {
                compile(rest.get(0), System.out);
                return;
            }
            java.nio.file.Path source = java.nio.file.Paths.get(rest.get(0));
            java.nio.file.Path output = java.nio.file.Paths.get(rest.get(1));
            if (java.nio.file.Files.exists(output) && java.nio.file.Files.isSameFile(source, output))
                throw new java.io.IOException("Input and output must be different files.");

            // 컴파일에 실패해도 기존 출력 파일을 보존한다.
            java.io.ByteArrayOutputStream buffer = new java.io.ByteArrayOutputStream();
            try (PrintStream out = new PrintStream(buffer, false, "UTF-8")) {
                compile(rest.get(0), out);
            }
            try (java.io.OutputStream out = java.nio.file.Files.newOutputStream(output)) {
                buffer.writeTo(out);
            }
        } catch (ParseException e) {
            System.err.println("Parse error in " + rest.get(0) + ":\n" + e);
            System.exit(2);
        } catch (java.io.IOException e) {
            System.err.println("I/O error:\n" + e);
            System.exit(3);
        }
    }

    static void compile(String path, PrintStream asm) throws ParseException, java.io.IOException {
        // 0. 파싱
        Program root;
        try (java.io.InputStream in = new java.io.FileInputStream(path)) {
            root = new MiniJavaParser(in).Goal();
        }

        // 0. 타입 검사 (chap5) - 심볼 테이블을 IR 변환에서도 사용한다
        ErrorMsg error = new ErrorMsg();
        SymbolTable table = new SymbolTable();
        root.accept(new BuildSymbolTableVisitor(table, error));
        root.accept(new TypeCheckVisitor(table, error));
        if (error.anyErrors) {
            System.err.println("Type check failed.");
            System.exit(1);
        }

        // 1. [7장] AST -> Tree IR (main 이 항상 첫 번째 프로시저)
        List<IRTranslator.ProcedureIR> procedures = new IRTranslator(table).translate(root);

        // 레지스터 Temp 는 $sp, $a0 처럼, 나머지는 t12 처럼 출력
        Temp.TempMap tmap = new Temp.CombineMap(Frame.regNameMap(), new Temp.DefaultMap());
        Tree.Print printer = new Tree.Print(System.out, tmap);

        asm.println("  .text");
        asm.println("  .globl main");

        for (IRTranslator.ProcedureIR p : procedures) {
            if (verbose) {
                System.out.println();
                System.out.println("================ Function " + p.name + " ================");
                System.out.println("=== [7] IR (unscheduled) ===");
                printer.prStm(p.body);
            }

            // 2. [8장] 정규화 -> 기본 블록 -> 트레이스
            Tree.StmList linear = Canon.Canon.linearize(p.body);
            Canon.BasicBlocks blocks = new Canon.BasicBlocks(linear);
            if (verbose) {
                System.out.println("=== [8] Canonical linearized ===");
                for (Tree.StmList l = linear; l != null; l = l.tail)
                    printer.prStm(l.head);
                System.out.println("=== [8] Basic blocks (done = " + blocks.done + ") ===");
                int k = 0;
                for (Canon.StmListList b = blocks.blocks; b != null; b = b.tail) {
                    System.out.println("-- block " + (k++) + " --");
                    for (Tree.StmList l = b.head; l != null; l = l.tail)
                        printer.prStm(l.head);
                }
            }

            // (주의: TraceSchedule 은 BasicBlocks 의 리스트를 직접 고치므로 블록 출력 뒤에 호출)
            Canon.TraceSchedule trace = new Canon.TraceSchedule(blocks);
            if (verbose) {
                System.out.println("=== [8] Trace scheduled ===");
                for (Tree.StmList l = trace.stms; l != null; l = l.tail)
                    printer.prStm(l.head);
            }

            // 3. [9장] 명령어 선택 (Temp 를 쓰는 MIPS)
            Assem.InstrList instrs = new Codegen.Codegen(p.frame).codegen(trace.stms);
            instrs = p.frame.procEntryExit2(instrs);
            if (verbose) {
                System.out.println("=== [9] MIPS (before register allocation) ===");
                printInstrs(System.out, instrs, tmap);
            }

            // 4. 간단 레지스터 할당 (모든 Temp 를 스택 슬롯에)
            RegAlloc.SimpleRegAlloc ra = new RegAlloc.SimpleRegAlloc(instrs);

            // 5. 프롤로그/에필로그를 붙여 .s 로 출력
            Mips.Proc proc = p.frame.procEntryExit3(ra.instrs, ra.frameSize);
            if (verbose)
                System.out.println("=== [11] MIPS (after register allocation, frame " + ra.frameSize + " bytes) ===");
            asm.println();
            asm.print(proc.prolog);
            printInstrs(asm, proc.body, Frame.regNameMap());
            asm.print(proc.epilog);
        }

        asm.println();
        asm.print(Frame.runtime());
    }

    static void printInstrs(PrintStream out, Assem.InstrList list, Temp.TempMap map) {
        for (Assem.InstrList l = list; l != null; l = l.tail) {
            Assem.Instr i = l.head;
            if (i.assem.isEmpty())
                continue; // procEntryExit2 의 sink 는 출력하지 않음
            if (i instanceof Assem.LABEL)
                out.println(i.format(map));
            else
                out.println("  " + i.format(map));
        }
    }
}
