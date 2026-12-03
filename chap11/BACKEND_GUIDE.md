# [프로젝트 3] MiniJava → MIPS 컴파일러 따라하기 (코드 포함)

> 기준 자료: 강의 슬라이드 **7장(중간 코드), 8장(기본 블록과 트레이스), 9장(명령어 선택)**,
> 교수님 레포 `kwanghoon/Lecture_Compiler_MiniJava` 의 제공 소스와 `chap7/IRTranslator_spec.md` 명세.
>
> 이 문서의 코드는 모두 이 프로젝트에 넣어 **컴파일하고 실행까지 해 본 코드**입니다.
> 생성한 `.s` 파일은 MARS 대신 간이 MIPS 시뮬레이터로 돌려서, 샘플 8개 중 7개가 javac 실행 결과와 똑같이 나오는 것을 확인했습니다
> (TreeVisitor 는 명세의 정적 디스패치 때문에 다름 → 8장 한계).
> **MARS 에서의 최종 확인은 STEP 7 에서 직접 해 주세요.**

---

## 0. 과제 요구사항과 이 문서의 대응

| 과제 요구사항 | 이 문서 | 구분 |
|---|---|---|
| chap5 타입 검사기를 base 소스로 시작 | STEP 0 | 기존 (과제 2) |
| chap6 Frame 소스 (제공 예정) | STEP 1 — 제공 전에 쓸 `Mips.Frame` 과, 제공본과 맞춰 볼 API 표 | 제공 예정 |
| chap7 Translate 구현 | STEP 2 | **구현** |
| chap8 Canonical Tree, Basic Blocks, Traces | STEP 3 (제공 소스 연결) | 제공 |
| chap9 Instruction Selection (Maximal Munch) | STEP 4 | **구현** |
| 간단 레지스터 할당 | STEP 5 | **구현** |
| 8개 샘플을 MIPS 로 컴파일, MARS 로 실행 | STEP 6, 7 | **구현** |
| javac 실행 결과와 비교, 표로 정리 | STEP 7 (자동 비교 스크립트) | 리포트 |
| [옵션] chap10 Liveness + chap11 레지스터 할당 (+5점) | 9장 | 옵션 |
| AI 어시스턴트 사용 내역 | 10장 | 리포트 |

### 파이프라인

```
programs/*.java
  │ MiniJavaParser, BuildSymbolTableVisitor, TypeCheckVisitor      (chap5 base)
  ▼
AST + SymbolTable
  │ STEP 2  translate.IRTranslator                                   (7장, 구현)
  ▼
프로시저마다 ProcedureIR(이름, Frame, Tree.Stm)
  │ STEP 3  Canon.linearize → BasicBlocks → TraceSchedule           (8장, 제공)
  ▼
Tree.StmList (SEQ/ESEQ 없음, CJUMP 뒤에 false 라벨)
  │ STEP 4  Codegen.Codegen (Maximal Munch)                          (9장, 구현)
  ▼
Assem.InstrList (피연산자 = Temp)
  │ STEP 5  RegAlloc.SimpleRegAlloc (모든 Temp 를 스택 슬롯에)        (구현)
  ▼
Assem.InstrList (피연산자 = 실제 레지스터)
  │ STEP 6  Frame.procEntryExit3 (프롤로그/에필로그) + Frame.runtime()
  ▼
out/이름.s  ──►  STEP 7  MARS 실행, javac 결과와 비교
```

### 최종 `chap11/` 폴더 (그대로 zip 해서 제출)

| 경로 | 출처 | 역할 |
|---|---|---|
| `*.jj`, `MiniJavaParser*.java`, `syntaxtree/`, `visitor/`, `symbol/` | chap5 base | 파서 · AST · 타입 검사 |
| `Temp/`, `Util/` | 제공 + **수정** | `Temp`, `Label`, `TempList`, `BoolList` … |
| `Tree/` | 제공 + **수정** | Tree IR 노드, `Print` |
| `Canon/` | 제공 (**chap9 폴더본**) + **수정** | `Canon`, `BasicBlocks`, `TraceSchedule` |
| `Assem/` | 제공 | `Instr`, `OPER`, `MOVE`, `LABEL` |
| `Mips/` | 직접 작성 (chap6 제공본이 오면 교체/맞춤) | `Frame`, `Access`, `InReg`, `InFrame`, `Proc` |
| `translate/IRTranslator.java` | **구현** | 7장 |
| `Codegen/Codegen.java` | **구현** | 9장 |
| `RegAlloc/SimpleRegAlloc.java` | **구현** | 간단 레지스터 할당 |
| `CompilerMain.java` | **구현** | 실행기: `.s` 생성 |
| `test_all.ps1` | **구현** | STEP 7 비교 스크립트 |
| `out/` | 실행 결과 | `.s`, 실행 결과, 비교 표 |

> 💡 단계마다 **컴파일 → 실행 → 확인 포인트** 를 보고 커밋해 두세요. 문제가 생기면 바로 앞 단계로 돌아갈 수 있습니다.

---

## STEP 0. `chap11` 폴더 만들기 + 제공 소스 가져오기

### 0-1. chap5 타입 검사기를 복사해 `chap11` 만들기

`Compiler_Assignment` 폴더에서 실행합니다. (이 프로젝트의 `minijava_ast_project1` 이 chap5 타입 검사기입니다.)

```powershell
cd "C:\Users\woo\OneDrive\문서\GitHub\Compiler_Assignment"
```

```powershell
Copy-Item minijava_ast_project1 chap11 -Recurse
```

```powershell
Get-ChildItem chap11 -Recurse -Filter *.class | Remove-Item
```

### 0-2. 교수님 레포 받기

```powershell
cd "C:\Users\woo\OneDrive\문서\GitHub"
```

```powershell
git clone https://github.com/kwanghoon/Lecture_Compiler_MiniJava.git
```

### 0-3. 제공 소스 복사

이제부터 **모든 명령은 `chap11` 폴더에서** 실행합니다.

```powershell
cd "C:\Users\woo\OneDrive\문서\GitHub\Compiler_Assignment\chap11"
```

아래 블록을 통째로 실행하세요.

```powershell
$L = "..\..\Lecture_Compiler_MiniJava\AndrewAppel"
New-Item -ItemType Directory -Force Temp, Util, Tree, Canon, Assem | Out-Null
Copy-Item "$L\chap6\Temp\*.java" Temp\
Copy-Item "$L\chap6\Util\BoolList.java" Util\
Copy-Item "$L\chap7\Tree\*.java" Tree\ -Exclude EXP.java, Exp1.java
Copy-Item "$L\chap7\Tree\EXP.java" Tree\EXPSTM.java
Copy-Item "$L\chap7\Tree\Exp1.java" Tree\Exp.java
Copy-Item "$L\chap9\Canon\*.java" Canon\
Copy-Item "$L\chap9\Assem\*.java" Assem\
```

> ⚠️ **위 명령 그대로** 복사하세요. 함정이 두 개 있습니다.
> 1. **Canon 은 `chap8` 이 아니라 `chap9` 폴더 것**을 씁니다. 레포의 `chap8/Canon` 일부 파일(예: `StmListList.java`)은 소스가 아니라 웹 아카이브 HTML 이라 컴파일되지 않습니다. 같은 코드의 정상본이 `chap9/Canon` 에 있습니다. (교수님이 chap8 소스를 새로 제공하시면 그것을 쓰고, 아래 0-4 ⑥ 수정만 똑같이 하면 됩니다.)
> 2. **윈도우는 파일 이름 대소문자를 구분하지 않습니다.** `Tree` 에는 식 클래스 `Exp` 와 문장 클래스 `EXP` 가 있는데 `Exp.java` 와 `EXP.java` 는 윈도우에서 같은 파일입니다(슬라이드 13쪽 주의). 그래서 **문장 클래스 `EXP` 를 `EXPSTM` 으로 이름을 바꿉니다.** 의미는 교재의 `EXP(e)` 그대로이고 출력도 `EXP(` 로 똑같습니다. `Tree\EXP.java` 라는 파일이 생기지 않도록 위 순서대로 복사하세요.

### 0-4. 제공 소스 수정 (6개 파일)

VS Code `Ctrl+H` 에서 **대소문자 구분(Alt+C)** 과 **단어 단위(Alt+W)** 를 켜고 고치면 편합니다.

**① `Temp/CombineMap.java`, `Temp/DefaultMap.java`, `Temp/TempMap.java`** — 세 파일 모두 `Temp.Temp t` → `Temp t`

> `Temp` 패키지 안에서는 `Temp` 가 클래스 `Temp.Temp` 로 해석되므로 `Temp.Temp` 를 찾지 못합니다.

**② `Temp/Label.java`** — 레포에 `Symbol` 패키지가 없으므로 아래 두 부분 삭제

```java
import Symbol.Symbol;
```
```java
  /**
   * Makes a new label whose name is the same as a symbol.
   */
   public Label(Symbol s) {
	this(s.toString());
   }
```

**③ `Tree/EXPSTM.java`** — 수정 후 파일 전체가 아래와 같아야 합니다.

```java
package Tree;
import Temp.Temp;
import Temp.Label;
public class EXPSTM extends Stm {
  public Exp exp; 
  public EXPSTM(Exp e) {exp=e;}
  public ExpList kids() {return new ExpList(exp,null);}
  public Stm build(ExpList kids) {
    return new EXPSTM(kids.head);
  }
}
```

**④ `Tree/Print.java`** — 65번째 줄과 75번째 줄의 클래스 이름만 변경 (출력 문자열 `"EXP("` 는 그대로)

```java
  void prStm(EXPSTM s, int d) {
```
```java
   else if (s instanceof EXPSTM) prStm((EXPSTM)s, d);
```

**⑤ `Tree/JUMP.java`** — 맨 위 import 두 줄 삭제

```java
import Temp.Temp;
import Temp.Label;
```

> `import Temp.Temp;` 가 있으면 `Temp.LabelList` 의 `Temp` 가 클래스로 해석되어 오류가 납니다.

**⑥ `Canon/Canon.java`** — `Tree.EXP` → `Tree.EXPSTM` (대소문자 구분 + 단어 단위! `Tree.Exp`, `Tree.ExpList` 는 그대로). 7곳: 18, 31, 32, 63, 72(2곳), 97번째 줄.

### 0-5. 컴파일 확인

```powershell
javac -encoding UTF-8 *.java syntaxtree\*.java visitor\*.java symbol\*.java Temp\*.java Util\*.java Tree\*.java Canon\*.java Assem\*.java
```

`Note: ... unchecked or unsafe operations.` 외에 오류가 없으면 STEP 0 완료.

> 🔎 새 `.java` 파일은 **UTF-8 (BOM 없음)** 으로 저장하세요 (VS Code 기본값). BOM 이 있으면 `illegal character: '\ufeff'` 오류가 납니다.

---

## STEP 1. Frame (chap6) — `Mips` 패키지

chap6 Frame 소스는 제공 예정이므로, **그 전까지는 아래 `Mips` 패키지로 진행**합니다.
뒤 단계(Translate, Codegen, RegAlloc)가 Frame 에 기대하는 것은 아래 표가 전부입니다. 제공본이 오면 이 표와 비교해서,
이름이 다른 것만 바꾸거나 제공 Frame 을 감싸는 얇은 클래스를 두면 됩니다.

| API | 쓰는 곳 | 의미 |
|---|---|---|
| `FP`, `SP`, `RA`, `RV`, `ZERO` | Translate, Codegen, RegAlloc | 특수 레지스터를 나타내는 `Temp` |
| `argReg(i)`, `numArgRegs()` | Codegen, `procEntryExit1` | `$a0`~`$a3` |
| `callerSaves()`, `calleeSaves()` | Codegen | `$t0~$t9`, `$s0~$s7` |
| `new Frame(이름, escapes)`, `getFormals()`, `allocLocal(false)` | Translate | 형식 인자/지역 변수 위치 |
| `procEntryExit1(body)` | Translate | view shift + callee-save |
| `procEntryExit2(instrs)` | CompilerMain | 함수 끝 sink |
| `procEntryExit3(instrs, frameSize)` | CompilerMain | 프롤로그/에필로그 (STEP 6) |
| `isRegister(t)`, `SCRATCH1/2`, `FIRST_SLOT_OFFSET` | RegAlloc | 간단 레지스터 할당 (STEP 5) |
| `regNameMap()` | 출력 | 특수 Temp → `"$sp"` 같은 이름 |
| `runtime()`, `printLabel()` 등 | Translate, CompilerMain | 런타임 루틴 `_print`, `_heapAlloc`, `_allocArray` |

```powershell
New-Item -ItemType Directory -Force Mips, translate, Codegen, RegAlloc, out | Out-Null
```

**`Mips/Access.java`**

```java
package Mips;

/** 변수 하나가 "어디에" 저장되는지를 나타내는 추상 클래스 (교재의 Frame.Access) */
public abstract class Access {
  /** fp(프레임 포인터) 식을 받아서, 이 변수를 읽고 쓰는 Tree 식을 돌려준다. */
  public abstract Tree.Exp exp(Tree.Exp framePtr);
}
```

**`Mips/InReg.java`**

```java
package Mips;

/** 레지스터(임시 변수 Temp)에 저장되는 변수 */
public class InReg extends Access {
  public final Temp.Temp temp;

  public InReg(Temp.Temp temp) { this.temp = temp; }

  public Tree.Exp exp(Tree.Exp framePtr) { return new Tree.TEMP(temp); }

  public String toString() { return "InReg(" + temp + ")"; }
}
```

**`Mips/InFrame.java`**

```java
package Mips;

/** 스택 프레임의 fp + offset 위치에 저장되는 변수 */
public class InFrame extends Access {
  public final int offset;

  public InFrame(int offset) { this.offset = offset; }

  public Tree.Exp exp(Tree.Exp framePtr) {
    return new Tree.MEM(new Tree.BINOP(Tree.BINOP.PLUS, framePtr, new Tree.CONST(offset)));
  }

  public String toString() { return "InFrame(" + offset + ")"; }
}
```

**`Mips/Proc.java`**

```java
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
```

**`Mips/Frame.java`** — STEP 5, 6 에서 쓸 메서드까지 처음부터 모두 넣어 둡니다.

```java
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
 *  - static 멤버  : 기계 레지스터를 나타내는 특수 Temp, 런타임 함수 라벨
 *  - 인스턴스 멤버: 메서드 하나의 이름, 형식 인자(Access) 목록, 지역 변수 배치
 */
public class Frame implements TempMap {

  // ---------------------------------------------------------------
  // 1. 기계 의존 상수
  // ---------------------------------------------------------------
  public static final int WORD_SIZE = 4;
  public static int wordSize() { return WORD_SIZE; }

  // ---------------------------------------------------------------
  // 2. 특수 레지스터 (각각을 하나의 Temp 로 표현한다)
  // ---------------------------------------------------------------
  public static final Temp ZERO = new Temp();   // $zero : 항상 0
  public static final Temp FP   = new Temp();   // $fp   : 프레임 포인터
  public static final Temp SP   = new Temp();   // $sp   : 스택 포인터
  public static final Temp RA   = new Temp();   // $ra   : 복귀 주소
  public static final Temp RV   = new Temp();   // $v0   : 반환값
  public static final Temp RV2  = new Temp();   // $v1

  private static final Temp[] ARG_REGS     = newTemps(4);   // $a0 ~ $a3
  private static final Temp[] CALLEE_SAVES = newTemps(8);   // $s0 ~ $s7
  private static final Temp[] CALLER_SAVES = newTemps(10);  // $t0 ~ $t9

  private static final Map<Temp, String> REG_NAMES = new HashMap<Temp, String>();
  static {
    REG_NAMES.put(ZERO, "$zero");
    REG_NAMES.put(FP, "$fp");
    REG_NAMES.put(SP, "$sp");
    REG_NAMES.put(RA, "$ra");
    REG_NAMES.put(RV, "$v0");
    REG_NAMES.put(RV2, "$v1");
    for (int i = 0; i < ARG_REGS.length; i++)     REG_NAMES.put(ARG_REGS[i], "$a" + i);
    for (int i = 0; i < CALLEE_SAVES.length; i++) REG_NAMES.put(CALLEE_SAVES[i], "$s" + i);
    for (int i = 0; i < CALLER_SAVES.length; i++) REG_NAMES.put(CALLER_SAVES[i], "$t" + i);
  }

  private static Temp[] newTemps(int n) {
    Temp[] ts = new Temp[n];
    for (int i = 0; i < n; i++) ts[i] = new Temp();
    return ts;
  }

  /** 레지스터 할당용 임시 레지스터 $t8, $t9 (한 명령어 안에서만 잠깐 쓴다) */
  public static final Temp SCRATCH1 = CALLER_SAVES[8];
  public static final Temp SCRATCH2 = CALLER_SAVES[9];

  /** t 가 실제 기계 레지스터를 나타내는 특수 Temp 인가? */
  public static boolean isRegister(Temp t) { return REG_NAMES.containsKey(t); }

  public static int numArgRegs()       { return ARG_REGS.length; }
  public static Temp argReg(int i)     { return ARG_REGS[i]; }
  public static TempList callerSaves() { return toList(CALLER_SAVES); }
  public static TempList calleeSaves() { return toList(CALLEE_SAVES); }

  private static TempList toList(Temp[] ts) {
    TempList l = null;
    for (int i = ts.length - 1; i >= 0; i--) l = new TempList(ts[i], l);
    return l;
  }

  /** 특수 Temp -> "$sp" 같은 레지스터 이름, 일반 Temp -> null */
  public static TempMap regNameMap() {
    return new TempMap() {
      public String tempMap(Temp t) { return REG_NAMES.get(t); }
    };
  }

  public String tempMap(Temp t) { return REG_NAMES.get(t); }

  // ---------------------------------------------------------------
  // 3. 런타임 함수 라벨 (같은 이름의 Label 을 여러 번 만들지 않도록 하나씩만 둔다)
  // ---------------------------------------------------------------
  private static final Label PRINT       = new Label("_print");
  private static final Label HEAP_ALLOC  = new Label("_heapAlloc");
  private static final Label ALLOC_ARRAY = new Label("_allocArray");

  public static Label printLabel()      { return PRINT; }
  public static Label heapAllocLabel()  { return HEAP_ALLOC; }
  public static Label allocArrayLabel() { return ALLOC_ARRAY; }

  // ---------------------------------------------------------------
  // 4. 프레임 하나 (= 메서드 하나)
  // ---------------------------------------------------------------
  public final Label name;
  private final List<Access> formals = new ArrayList<Access>();
  private int localOffset = 0;            // 다음 지역 슬롯: fp-4, fp-8, ...

  /**
   * @param name    프로시저 이름 (예: "Fac_ComputeFac")
   * @param escapes 형식 인자마다 escape 여부 (this 포함). MiniJava 에서는 모두 false.
   */
  public Frame(String name, BoolList escapes) {
    this.name = new Label(name);
    for (BoolList b = escapes; b != null; b = b.tail)
      formals.add(allocLocal(b.head));
  }

  public List<Access> getFormals() { return formals; }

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
    if (i < ARG_REGS.length) return new Tree.TEMP(ARG_REGS[i]);          // $a0 ~ $a3
    return new Tree.MEM(new Tree.BINOP(Tree.BINOP.PLUS,                   // 5번째부터는 스택
        new Tree.TEMP(FP), new Tree.CONST((i - ARG_REGS.length) * WORD_SIZE)));
  }

  /**
   * 7장 procEntryExit1 : 함수 본문 앞뒤에
   *   (1) view shift  : 인자 레지스터/스택 -> 형식 인자의 Access 로 복사
   *   (2) callee-save : $s0~$s7 을 새 Temp 에 저장했다가 끝에서 역순으로 복구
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
    if (body == null) return new Assem.InstrList(sinkInstr, null);
    Assem.InstrList last = body;
    while (last.tail != null) last = last.tail;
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
   *   fp+0, fp+4 ... : 5번째 이후 인자 (호출자가 둔 것)
   *   fp-4           : 저장한 $ra
   *   fp-8           : 이전 $fp
   *   fp-12 ...      : 레지스터 할당이 쓰는 슬롯
   *   sp = fp - frameSize
   */
  public Proc procEntryExit3(Assem.InstrList body, int frameSize) {
    String prolog = name + ":\n"
        + "    sw $ra, -4($sp)\n"
        + "    sw $fp, -8($sp)\n"
        + "    move $fp, $sp\n"
        + "    addi $sp, $sp, -" + frameSize + "\n";
    String epilog = "    move $sp, $fp\n"
        + "    lw $ra, -4($fp)\n"
        + "    lw $fp, -8($fp)\n";
    if (name.toString().equals("main")) epilog += "    li $v0, 10\n    syscall\n";   // 프로그램 종료
    else epilog += "    jr $ra\n";
    return new Proc(prolog, body, epilog);
  }

  /** 프레임 맨 위(fp-4, fp-8)에 $ra 와 이전 $fp 를 둔 뒤, 첫 슬롯의 오프셋 */
  public static final int FIRST_SLOT_OFFSET = -12;

  /** MARS 용 런타임 루틴 (syscall 1 = print_int, 11 = print_char, 9 = sbrk) */
  public static String runtime() {
    return "_print:\n"
        + "    li $v0, 1\n    syscall\n"
        + "    li $a0, 10\n    li $v0, 11\n    syscall\n"
        + "    jr $ra\n"
        + "_heapAlloc:\n"
        + "    li $v0, 9\n    syscall\n"
        + "    jr $ra\n"
        + "_allocArray:\n"
        + "    move $t0, $a0\n"
        + "    addi $a0, $a0, 1\n"
        + "    sll $a0, $a0, 2\n"
        + "    li $v0, 9\n    syscall\n"
        + "    sw $t0, 0($v0)\n"
        + "    jr $ra\n";
  }

  /** 문장 리스트 -> 오른쪽으로 중첩된 SEQ */
  private static Tree.Stm seq(List<Tree.Stm> stms) {
    if (stms.isEmpty()) return new Tree.EXPSTM(new Tree.CONST(0));
    Tree.Stm result = stms.get(stms.size() - 1);
    for (int i = stms.size() - 2; i >= 0; i--) result = new Tree.SEQ(stms.get(i), result);
    return result;
  }
}
```

꼭 이해할 부분:
- **특수 레지스터도 그냥 `Temp`** 입니다. `Frame.RV` 는 `$v0` 를 뜻하는 Temp 일 뿐이고, 출력할 때 `regNameMap()` 이 이름을 붙여 줍니다.
- **인자 전달 규약** (`incomingArg` 와 STEP 4 의 `munchCall` 이 반드시 일치해야 함):
  0~3번째 인자(`this` 가 0번째) → `$a0`~`$a3`, 4번째 이후 → 호출 직전 `$sp` 기준 `0($sp)`, `4($sp)` … = 피호출자의 `MEM(fp+0)`, `MEM(fp+4)` …
- **`procEntryExit1`** (슬라이드 39, 69쪽): ① view shift — `$a0` → `this` 의 Temp …, ② callee-save — `$s0~$s7` 을 새 Temp 에 저장했다가 끝에서 역순 복구.

---

## STEP 2. [7장] AST → Tree IR

### 2-1. 번역 규칙 (명세 `IRTranslator_spec.md` 5~7절)

| MiniJava | Tree IR | 명세 |
|---|---|---|
| `{ s1 … sn }` | `SEQ(s1, SEQ(…, sn))` | 5.1 |
| `x = e` (지역/매개변수) | `MOVE(TEMP t_x, e)` | 5.2 |
| `x = e` (필드) | `MOVE(MEM(this + offset), e)` | 5.2 |
| `if (e) s1 else s2` | `CJUMP(NE, e, 0, Lt, Lf); Lt: s1; JUMP Le; Lf: s2; Le:` | 5.3 |
| `while (e) s` | `Ltest: CJUMP(NE, e, 0, Lbody, Ldone); Lbody: s; JUMP Ltest; Ldone:` | 5.4 |
| `System.out.println(e)` | `EXP(CALL(NAME _print, [e]))` | 5.5 |
| `a[i] = v` | `MOVE(MEM(a + 4 + i*4), v)` | 5.6 |
| `n`, `true`, `false` | `CONST n`, `CONST 1`, `CONST 0` | 6.1 |
| `x` | `TEMP t_x` 또는 `MEM(this + offset)` | 6.2 |
| `this` | `TEMP t_this` | 6.3 |
| `e1 + e2`, `-`, `*` | `BINOP(PLUS/MINUS/MUL, e1, e2)` | 6.4 |
| `e1 < e2` | `ESEQ(t:=0; CJUMP(LT,e1,e2,Lt,Lf); Lt: t:=1; JUMP Le; Lf: Le:, TEMP t)` | 6.5 |
| `e1 && e2`, `!e` | `BINOP(AND, e1, e2)`, `BINOP(XOR, e, CONST 1)` | 6.6 |
| `a[i]`, `a.length` | `MEM(a + 4 + i*4)`, `MEM(a)` | 6.7, 6.8 |
| `e.m(a1..an)` | `CALL(NAME C_m, [e, a1, …, an])` | 6.9 |
| `new C()` | `ESEQ(t := _heapAlloc(필드수*4); 각 필드 := 0, TEMP t)` | 6.10 |
| `new int[e]` | `ESEQ(MOVE(t, CALL(NAME _allocArray, [e])), TEMP t)` | 6.11 |
| 메서드 `C.m` | `procEntryExit1(본문; MOVE(TEMP $v0, 반환식))` | 7 |

메모리 배치:

```
객체 (new C())                 배열 (new int[n])
 this+0 : 첫 번째 필드           a+0     : 길이 n
 this+4 : 두 번째 필드           a+4     : a[0]
 ...  (부모 필드 먼저)           a+4+4i  : a[i]
```

### 2-2. `translate/IRTranslator.java`

강의 [실습] 슬라이드(48~68쪽) 구조(`resultExp`/`resultStm`, `ProcedureIR`, `translate(root)`)를 따르되,
타입 정보는 **chap5 의 `SymbolTable` 을 재사용**합니다.

```java
package translate;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

import Tree.*;                 // Exp, Stm, MOVE, CJUMP ... (Tree IR)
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
 *  - AST 쪽 클래스는 이름이 Tree 쪽과 겹치므로(Exp, ExpList, Print ...)
 *    항상 syntaxtree.XXX 처럼 전체 이름으로 쓴다.
 *  - 이름만 쓴 Exp, Stm, MOVE ... 는 모두 Tree 패키지의 클래스이다.
 *  - 각 visit 메서드는 결과를 resultExp(식) 또는 resultStm(문장)에 담는다.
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

  private final SymbolTable table;                       // 타입 검사 단계에서 만든 심볼 테이블
  private final List<ProcedureIR> procedures = new ArrayList<ProcedureIR>();

  // 클래스 레이아웃: 클래스 이름 -> (필드 이름 -> 오프셋), 필드 개수
  private final Map<String, Map<String, Integer>> fieldOffsets = new HashMap<String, Map<String, Integer>>();
  private final Map<String, Integer> fieldCount = new HashMap<String, Integer>();

  // 지금 번역 중인 위치
  private String currentClassName;
  private ClassInfo currentClass;
  private MethodInfo currentMethod;
  private Map<String, Temp> env;                        // 지역변수/매개변수/this -> Temp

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
  private Exp exp(syntaxtree.Exp e) { e.accept(this); return resultExp; }
  private Stm stm(syntaxtree.Statement s) { s.accept(this); return resultStm; }

  private static Exp bin(int op, Exp l, Exp r) { return new BINOP(op, l, r); }
  private static Exp konst(int n) { return new CONST(n); }

  /** 문장 여러 개 -> 오른쪽으로 중첩된 SEQ. 비어 있으면 아무것도 안 하는 EXP(CONST 0). */
  private static Stm seq(Stm... stms) {
    List<Stm> list = new ArrayList<Stm>();
    for (Stm s : stms) if (s != null) list.add(s);
    return seq(list);
  }

  private static Stm seq(List<Stm> stms) {
    if (stms.isEmpty()) return new EXPSTM(konst(0));
    Stm result = stms.get(stms.size() - 1);
    for (int i = stms.size() - 2; i >= 0; i--) result = new SEQ(stms.get(i), result);
    return result;
  }

  /** 배열 원소 a[i] 의 주소 = a + 4 + i*4  (a+0 에는 길이가 들어 있다) */
  private static Exp elementAddr(Exp base, Exp index) {
    return bin(BINOP.PLUS, base, bin(BINOP.PLUS, konst(W), bin(BINOP.MUL, index, konst(W))));
  }

  /** this 를 담고 있는 Temp 식 */
  private Exp thisExp() {
    Temp t = env.get("this");
    if (t == null) throw new Error("'this' is not available in " + currentClassName);
    return new TEMP(t);
  }

  /**
   * 변수 이름 -> 그 변수를 나타내는 Tree 식 (읽기/쓰기 둘 다에 쓴다)
   *   지역 변수/매개변수 : TEMP(t)
   *   필드              : MEM(this + offset)
   */
  private Exp varExp(String name) {
    Temp t = env.get(name);
    if (t != null) return new TEMP(t);
    Integer off = fieldOffsets.get(currentClassName).get(name);
    if (off == null) throw new Error("Unknown variable " + name + " in " + currentClassName);
    return new MEM(bin(BINOP.PLUS, thisExp(), konst(off)));
  }

  private static Temp tempOf(Access a) {
    if (a instanceof InReg) return ((InReg) a).temp;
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
        name = c.i.s; vl = c.vl;
        parent.put(name, c.j.s);
      } else {
        syntaxtree.ClassDeclSimple c = (syntaxtree.ClassDeclSimple) cd;
        name = c.i.s; vl = c.vl;
      }
      List<String> fields = new ArrayList<String>();
      for (int j = 0; j < vl.size(); j++) fields.add(vl.elementAt(j).i.s);
      ownFields.put(name, fields);
    }

    fieldOffsets.put(n.m.i1.s, new HashMap<String, Integer>());   // 메인 클래스: 필드 없음
    fieldCount.put(n.m.i1.s, 0);
    for (String c : ownFields.keySet()) layoutOf(c, ownFields, parent, new HashSet<String>());
  }

  private List<String> layoutOf(String c, Map<String, List<String>> own,
                                Map<String, String> parent, Set<String> visiting) {
    List<String> all = new ArrayList<String>();
    String p = parent.get(c);
    if (p != null && own.containsKey(p) && visiting.add(c))
      all.addAll(layoutOf(p, own, parent, visiting));
    all.addAll(own.get(c));

    Map<String, Integer> offs = new HashMap<String, Integer>();
    for (int i = 0; i < all.size(); i++) offs.put(all.get(i), i * W);  // 같은 이름이면 자식 필드가 이긴다
    fieldOffsets.put(c, offs);
    fieldCount.put(c, all.size());
    return all;
  }

  // =================================================================
  // 메서드 호출 대상 찾기 (정적 디스패치)
  // =================================================================
  /** 수신 객체 식의 정적 클래스 이름 (모르면 null) */
  private String receiverClassOf(syntaxtree.Exp e) {
    if (e instanceof syntaxtree.This) return currentClassName;
    if (e instanceof syntaxtree.NewObject) return ((syntaxtree.NewObject) e).i.s;
    if (e instanceof syntaxtree.IdentifierExp) {
      syntaxtree.Type t = table.lookupVar(currentClass, currentMethod, ((syntaxtree.IdentifierExp) e).s);
      return (t instanceof syntaxtree.IdentifierType) ? ((syntaxtree.IdentifierType) t).s : null;
    }
    if (e instanceof syntaxtree.Call) {
      syntaxtree.Call c = (syntaxtree.Call) e;
      String cls = receiverClassOf(c.e);
      if (cls == null) return null;
      MethodInfo m = table.lookupMethod(cls, c.i.s);
      if (m != null && m.getReturnType() instanceof syntaxtree.IdentifierType)
        return ((syntaxtree.IdentifierType) m.getReturnType()).s;
    }
    return null;
  }

  /** 메서드를 실제로 선언한 클래스를 찾아 "클래스_메서드" 라벨 이름을 만든다 (상속된 메서드 대응) */
  private String methodLabel(String cls, String method) {
    Set<String> seen = new HashSet<String>();
    for (String c = cls; c != null && seen.add(c); ) {
      ClassInfo ci = table.getClass(c);
      if (ci == null) break;
      if (ci.getMethod(method) != null) return c + "_" + method;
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
    for (int i = 0; i < n.cl.size(); i++) n.cl.elementAt(i).accept(this);
  }

  public void visit(syntaxtree.MainClass n) {
    currentClassName = n.i1.s;
    currentClass = table.getClass(currentClassName);
    currentMethod = null;
    env = new HashMap<String, Temp>();

    Frame frame = new Frame("main", null);           // main 은 형식 인자가 없다
    Stm body = stm(n.s);
    procedures.add(new ProcedureIR("main", frame, frame.procEntryExit1(body)));
  }

  public void visit(syntaxtree.ClassDeclSimple n) {
    currentClassName = n.i.s;
    currentClass = table.getClass(currentClassName);
    for (int i = 0; i < n.ml.size(); i++) n.ml.elementAt(i).accept(this);
  }

  public void visit(syntaxtree.ClassDeclExtends n) {
    currentClassName = n.i.s;
    currentClass = table.getClass(currentClassName);
    for (int i = 0; i < n.ml.size(); i++) n.ml.elementAt(i).accept(this);
  }

  public void visit(syntaxtree.MethodDecl n) {
    currentMethod = currentClass.getMethod(n.i.s);
    env = new HashMap<String, Temp>();

    // 형식 인자 = this + 선언된 매개변수. MiniJava 는 escape 가 없으므로 모두 false.
    BoolList escapes = null;
    for (int j = 0; j <= n.fl.size(); j++) escapes = new BoolList(false, escapes);

    String label = methodLabel(currentClassName, n.i.s);
    Frame frame = new Frame(label, escapes);
    List<Access> formals = frame.getFormals();

    env.put("this", tempOf(formals.get(0)));
    for (int j = 0; j < n.fl.size(); j++)
      env.put(n.fl.elementAt(j).i.s, tempOf(formals.get(j + 1)));
    for (int j = 0; j < n.vl.size(); j++)
      env.put(n.vl.elementAt(j).i.s, tempOf(frame.allocLocal(false)));

    List<Stm> stms = new ArrayList<Stm>();
    for (int j = 0; j < n.sl.size(); j++) stms.add(stm(n.sl.elementAt(j)));
    stms.add(new MOVE(new TEMP(Frame.RV), exp(n.e)));            // return e  ->  $v0 <- e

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
    for (int i = 0; i < n.sl.size(); i++) stms.add(stm(n.sl.elementAt(i)));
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

  // System.out.println(e)  ->  EXP(CALL(NAME _print, [e]))
  public void visit(syntaxtree.Print n) {
    Exp e = exp(n.e);
    resultStm = new EXPSTM(new CALL(new NAME(Frame.printLabel()), new ExpList(e, null)));
  }

  // x = e
  public void visit(syntaxtree.Assign n) {
    Exp rhs = exp(n.e);
    resultStm = new MOVE(varExp(n.i.s), rhs);
  }

  // a[i] = v  ->  MOVE(MEM(a + 4 + i*4), v)
  public void visit(syntaxtree.ArrayAssign n) {
    Exp idx = exp(n.e1);
    Exp val = exp(n.e2);
    resultStm = new MOVE(new MEM(elementAddr(varExp(n.i.s), idx)), val);
  }

  // =================================================================
  // 식 (결과는 resultExp)
  // =================================================================
  // e1 && e2  ->  BINOP(AND, e1, e2)   (명세대로 비트 AND. 단락 평가 아님)
  public void visit(syntaxtree.And n) {
    Exp a = exp(n.e1);
    Exp b = exp(n.e2);
    resultExp = bin(BINOP.AND, a, b);
  }

  // e1 < e2  ->  ESEQ(t:=0; if e1<e2 then t:=1, TEMP t)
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

  public void visit(syntaxtree.Plus n)  { Exp a = exp(n.e1); Exp b = exp(n.e2); resultExp = bin(BINOP.PLUS, a, b); }
  public void visit(syntaxtree.Minus n) { Exp a = exp(n.e1); Exp b = exp(n.e2); resultExp = bin(BINOP.MINUS, a, b); }
  public void visit(syntaxtree.Times n) { Exp a = exp(n.e1); Exp b = exp(n.e2); resultExp = bin(BINOP.MUL, a, b); }

  // a[i]  ->  MEM(a + 4 + i*4)
  public void visit(syntaxtree.ArrayLookup n) {
    Exp base = exp(n.e1);
    Exp idx = exp(n.e2);
    resultExp = new MEM(elementAddr(base, idx));
  }

  // a.length  ->  MEM(a)
  public void visit(syntaxtree.ArrayLength n) {
    resultExp = new MEM(exp(n.e));
  }

  // e.m(a1..an)  ->  CALL(NAME C_m, [e, a1, ..., an])
  public void visit(syntaxtree.Call n) {
    String recvClass = receiverClassOf(n.e);
    Exp recv = exp(n.e);

    List<Exp> args = new ArrayList<Exp>();
    args.add(recv);
    for (int i = 0; i < n.el.size(); i++) args.add(exp(n.el.elementAt(i)));
    ExpList argList = null;
    for (int i = args.size() - 1; i >= 0; i--) argList = new ExpList(args.get(i), argList);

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

  // new int[e]  ->  ESEQ(MOVE(t, CALL(_allocArray, [e])), TEMP t)
  public void visit(syntaxtree.NewArray n) {
    Exp size = exp(n.e);
    Temp t = new Temp();
    Stm s = new MOVE(new TEMP(t),
        new CALL(new NAME(Frame.allocArrayLabel()), new ExpList(size, null)));
    resultExp = new ESEQ(s, new TEMP(t));
  }

  // new C()  ->  ESEQ(t := _heapAlloc(size); 각 필드 := 0, TEMP t)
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

  // !e  ->  e XOR 1
  public void visit(syntaxtree.Not n) {
    resultExp = bin(BINOP.XOR, exp(n.e), konst(1));
  }
}
```

읽는 순서:
1. **이름 충돌** — `syntaxtree` 와 `Tree` 둘 다 `Exp`, `ExpList`, `Print` 가 있으므로 AST 쪽은 항상 `syntaxtree.Exp` 처럼 전체 이름.
2. **`visit(Program)`** — `preScanClassLayouts` 로 필드 오프셋을 먼저 계산(부모 필드 먼저) → 메인 클래스 → 각 클래스.
3. **`visit(MethodDecl)`** — `this + 매개변수` 개수만큼 escape=false 로 `Frame` 생성 → formals 를 env 에 등록 → 문장 번역 → `MOVE(TEMP $v0, 반환식)` → `procEntryExit1`.
4. **`visit(Call)`** — `receiverClassOf` 로 수신 객체의 정적 클래스를 구하고, `methodLabel` 이 부모를 따라 올라가 **실제로 선언한 클래스**의 `A_m` 라벨을 만듭니다.
5. **`LessThan`, `NewObject`, `NewArray`** 는 `ESEQ(문장, TEMP t)` — STEP 3 의 Canon 이 없애 줍니다.

### 2-3. `CompilerMain.java` (중간 확인용 버전)

STEP 6 에서 최종 버전으로 바꿉니다. 그 전까지는 단계별 결과를 화면에서 보는 이 버전을 씁니다.

```java
import java.util.List;

import syntaxtree.Program;
import symbol.ErrorMsg;
import symbol.SymbolTable;
import visitor.BuildSymbolTableVisitor;
import visitor.TypeCheckVisitor;
import translate.IRTranslator;
import Mips.Frame;

/**
 * MiniJava 컴파일러 백엔드 실행기
 *   파싱 -> 타입 검사 -> [7장] Tree IR -> [8장] Canon/BasicBlocks/Trace -> [9장] MIPS 명령어 선택
 *
 * 사용법: java CompilerMain programs/Factorial.java
 */
public class CompilerMain {

  public static void main(String[] args) {
    if (args.length == 0) {
      System.out.println("usage: java CompilerMain <file.java> ...");
      return;
    }
    for (String path : args) {
      try {
        compile(path);
      } catch (ParseException e) {
        System.err.println("Parse error in " + path + ":\n" + e);
        System.exit(2);
      } catch (java.io.IOException e) {
        System.err.println("I/O error for " + path + ":\n" + e);
        System.exit(3);
      }
    }
  }

  static void compile(String path) throws ParseException, java.io.IOException {
    System.out.println("################ " + path + " ################");

    // 0. 파싱
    java.io.InputStream in = new java.io.FileInputStream(path);
    Program root = new MiniJavaParser(in).Goal();
    in.close();

    // 0. 타입 검사 (이전 과제) - 심볼 테이블을 IR 변환에서도 사용한다
    ErrorMsg error = new ErrorMsg();
    SymbolTable table = new SymbolTable();
    root.accept(new BuildSymbolTableVisitor(table, error));
    root.accept(new TypeCheckVisitor(table, error));
    if (error.anyErrors) {
      System.out.println("Type check failed.");
      System.exit(1);
    }

    // 1. [7장] AST -> Tree IR
    IRTranslator tr = new IRTranslator(table);
    List<IRTranslator.ProcedureIR> procedures = tr.translate(root);

    // 레지스터 Temp 는 $sp, $a0 처럼, 나머지는 t12 처럼 출력
    Temp.TempMap tmap = new Temp.CombineMap(Frame.regNameMap(), new Temp.DefaultMap());
    Tree.Print printer = new Tree.Print(System.out, tmap);

    for (IRTranslator.ProcedureIR p : procedures) {
      System.out.println();
      System.out.println("================ Function " + p.name + " ================");

      System.out.println("=== [7] IR (unscheduled) ===");
      printer.prStm(p.body);

      // >>> STEP 2 (8장) 코드를 여기에 추가 <<<

      // >>> STEP 3 (9장) 코드를 여기에 추가 <<<
    }
  }
}
```

### 2-4. 컴파일 & 실행

```powershell
javac -encoding UTF-8 *.java syntaxtree\*.java visitor\*.java symbol\*.java Temp\*.java Util\*.java Tree\*.java Canon\*.java Assem\*.java Mips\*.java translate\*.java
```

```powershell
java CompilerMain programs\Factorial.java
```

### ✅ STEP 2 확인 포인트

(Temp/라벨 번호는 코드가 조금만 달라도 바뀌므로 **모양**을 비교하세요.)

`main` 의 `print(new Fac().ComputeFac(10))`:

```
         EXP(
          CALL(
           NAME _print,
            CALL(
             NAME Fac_ComputeFac,
              ESEQ(
               MOVE(
                TEMP t28,
                CALL(
                 NAME _heapAlloc,
                  CONST 0)),
               TEMP t28),
              CONST 10))),
```

- [ ] `Function main`, `Function Fac_ComputeFac` 두 프로시저가 나온다.
- [ ] 함수 앞에 `MOVE(TEMP tN, TEMP $s0)`…`$s7`, 끝에 역순 복구가 있다.
- [ ] `Fac_ComputeFac` 앞에 `MOVE(TEMP t37, TEMP $a0)`(this), `MOVE(TEMP t38, TEMP $a1)`(num) 가 있다.
- [ ] 본문 끝에 `MOVE(TEMP $v0, …)` 가 있다.
- [ ] 8개 예제가 모두 예외 없이 실행된다:

```powershell
Get-ChildItem programs\*.java | ForEach-Object { java CompilerMain $_.FullName > $null; "$($_.Name): exit $LASTEXITCODE" }
```

---

## STEP 3. [8장] Canonical Tree · Basic Blocks · Traces (제공 소스 연결)

### 3-1. 제공 코드가 하는 일 (리포트의 8장 설명에 사용)

| 단계 | 클래스/메서드 | 하는 일 |
|---|---|---|
| ① 정규화 | `Canon.linearize(Stm)` | 그림 8.1 규칙으로 **ESEQ 를 위로 끌어올려 제거**. 인자 안의 `CALL` 은 `ESEQ(MOVE(TEMP t, CALL), TEMP t)` 로 바꿔 **CALL 이 `EXP(CALL)` / `MOVE(TEMP, CALL)` 바로 아래에만** 오게 함. `commute` 는 보수적으로 `CONST`/`NAME` 이거나 문장이 no-op 일 때만 순서를 바꿔도 된다고 보고, 아니면 새 Temp 에 저장. 마지막에 SEQ 를 풀어 **문장 리스트**로 |
| ② 기본 블록 | `new BasicBlocks(StmList)` | `LABEL` 에서 시작, `JUMP`/`CJUMP` 에서 끝. 라벨이 없으면 새로 붙이고, 점프로 안 끝나면 다음 블록으로 `JUMP` 추가. 맨 끝은 `JUMP done` |
| ③ 트레이스 | `new TraceSchedule(BasicBlocks)` | 알고리즘 8.2. **모든 `CJUMP` 바로 뒤에 false 라벨**이 오도록 배치: false 블록을 뒤에 두거나, 조건을 뒤집거나(`notRel`), 새 라벨 + `JUMP` 삽입. 바로 이어지는 `JUMP L; LABEL L` 은 블록을 붙이며 사라짐 |

### 3-2. `CompilerMain.java` 에 추가

`// >>> STEP 2 (8장) 코드를 여기에 추가 <<<` 주석 **바로 아래**에 넣습니다.

```java
      // 2-1. 정규화: SEQ/ESEQ 제거, CALL 을 최상위로 -> 문장 리스트
      Tree.StmList linear = Canon.Canon.linearize(p.body);
      System.out.println("=== [8] Canonical linearized ===");
      for (Tree.StmList l = linear; l != null; l = l.tail) printer.prStm(l.head);

      // 2-2. 기본 블록
      Canon.BasicBlocks blocks = new Canon.BasicBlocks(linear);
      System.out.println("=== [8] Basic blocks (done = " + blocks.done + ") ===");
      int k = 0;
      for (Canon.StmListList b = blocks.blocks; b != null; b = b.tail) {
        System.out.println("-- block " + (k++) + " --");
        for (Tree.StmList l = b.head; l != null; l = l.tail) printer.prStm(l.head);
      }

      // 2-3. 트레이스 스케줄 (주의: BasicBlocks 의 리스트를 직접 고쳐 쓰므로 블록 출력 뒤에 호출)
      Canon.TraceSchedule trace = new Canon.TraceSchedule(blocks);
      System.out.println("=== [8] Trace scheduled ===");
      for (Tree.StmList l = trace.stms; l != null; l = l.tail) printer.prStm(l.head);
```

> ⚠️ `TraceSchedule` 은 `BasicBlocks` 의 리스트를 **직접 고쳐서** 이어 붙입니다. 블록 출력은 반드시 `TraceSchedule` 생성 **전에**.

### 3-3. 컴파일 & 실행 — STEP 2 와 같은 명령

### ✅ STEP 3 확인 포인트

`main` 의 `[8] Canonical linearized` — 중첩 `CALL` 이 각각 최상위 문장으로 올라와 있어야 합니다:

```
MOVE(
 TEMP t28,
 CALL(
  NAME _heapAlloc,
   CONST 0))
MOVE(
 TEMP t49,
 CALL(
  NAME Fac_ComputeFac,
   TEMP t28,
   CONST 10))
EXP(
 CALL(
  NAME _print,
   TEMP t49))
```

- [ ] `[8] Canonical linearized` 에 `SEQ`, `ESEQ` 가 없다.
- [ ] 각 기본 블록이 `LABEL` 로 시작하고 `JUMP`/`CJUMP` 로 끝난다.
- [ ] `[8] Trace scheduled` 에서 모든 `CJUMP(…, Lt, Lf)` 바로 다음이 `LABEL Lf` 다.

---

## STEP 4. [9장] Instruction Selection (Maximal Munch)

### 4-1. 타일 표

| Tree 패턴 | MIPS | 비고 |
|---|---|---|
| `LABEL L` / `JUMP(NAME L)` | `L:` / `j L` | |
| `CJUMP(op, a, b, Lt, Lf)` | `blt/bge/beq/bne… a, b, Lt` | Lf 는 바로 다음 (트레이스 덕분) |
| `CJUMP(op, a, CONST 0, …)` | `bne a, $zero, Lt` | `li` 생략 |
| `MOVE(MEM(e+k), v)` | `sw v, k(e)` | |
| `MOVE(TEMP d, MEM(e+k))` | `lw d, k(e)` | |
| `MOVE(TEMP d, CONST k)` | `li d, k` | |
| `MOVE(TEMP d, CALL(…))` / `EXP(CALL(…))` | 호출 시퀀스 (+ `move d, $v0`) | |
| `MOVE(TEMP d, e)` | `move d, e` | `Assem.MOVE` |
| `BINOP(PLUS, e, CONST k)` | `addi d, e, k` | `k+e`, `e-k` 도 |
| `BINOP(op, a, b)` | `add/sub/mul/and/xor… d, a, b` | |
| `MEM(e+k)` / `CONST k` / `NAME L` / `TEMP t` | `lw` / `li` / `la` / (없음) | |

호출 시퀀스 (`munchCall`, 슬라이드 75~81쪽):

```
  (인자들을 Temp 로 계산)
  addi $sp, $sp, -4*k          # 5번째 이후 인자가 k 개 있을 때만
  move $a0, t_this … move $a3, t_arg3
  sw   t_arg4, 0($sp) …
  jal  C_m                     # def = $t0~$t9, $a0~$a3, $v0, $v1, $ra
  addi $sp, $sp, 4*k
  move t_result, $v0
```

### 4-2. `Codegen/Codegen.java`

```java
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
 *  - 입력 : Canon 으로 정규화 + TraceSchedule 을 거친 Tree.StmList
 *           (SEQ/ESEQ 없음, CALL 은 EXP(CALL) 또는 MOVE(TEMP, CALL) 에만 나타남)
 *  - 출력 : Assem.InstrList (레지스터 할당 전이므로 피연산자는 Temp)
 *
 *  Tree 와 Assem 에 LABEL, MOVE 라는 같은 이름의 클래스가 있으므로
 *  항상 Tree.LABEL / Assem.LABEL 처럼 패키지 이름을 붙여 쓴다.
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
    for (Tree.StmList l = stms; l != null; l = l.tail) munchStm(l.head);
    InstrList result = head;
    head = last = null;
    return result;
  }

  /** 만든 명령어를 리스트 끝에 붙인다. */
  private void emit(Instr inst) {
    if (last == null) head = last = new InstrList(inst, null);
    else last = last.tail = new InstrList(inst, null);
  }

  private static TempList L(Temp h, TempList t) { return new TempList(h, t); }
  private static TempList L(Temp h) { return new TempList(h, null); }

  // -----------------------------------------------------------------
  // 문장
  // -----------------------------------------------------------------
  private void munchStm(Tree.Stm s) {
    if (s instanceof Tree.SEQ) {                       // Canon 이후엔 없어야 하지만 방어적으로
      munchStm(((Tree.SEQ) s).left);
      munchStm(((Tree.SEQ) s).right);

    } else if (s instanceof Tree.LABEL) {             // L1:
      Label lab = ((Tree.LABEL) s).label;
      emit(new Assem.LABEL(lab.toString() + ":", lab));

    } else if (s instanceof Tree.JUMP) {              // j L  /  jr r
      Tree.JUMP j = (Tree.JUMP) s;
      if (j.exp instanceof Tree.NAME) {
        emit(new OPER("j `j0", null, null, j.targets));
      } else {
        Temp t = munchExp(j.exp);
        emit(new OPER("jr `s0", null, L(t), j.targets));
      }

    } else if (s instanceof Tree.CJUMP) {             // beq/bne/blt ... (false 쪽은 바로 다음에 오므로 fall-through)
      Tree.CJUMP c = (Tree.CJUMP) s;
      Temp a = munchExp(c.left);
      Temp b = isConst(c.right, 0) ? Frame.ZERO : munchExp(c.right);   // x != 0  ->  bne x, $zero
      emit(new OPER(branchOp(c.relop) + " `s0, `s1, `j0", null, L(a, L(b)),
                    new LabelList(c.iftrue, new LabelList(c.iffalse, null))));

    } else if (s instanceof Tree.MOVE) {
      munchMove((Tree.MOVE) s);

    } else if (s instanceof Tree.EXPSTM) {
      Tree.Exp e = ((Tree.EXPSTM) s).exp;
      if (e instanceof Tree.CALL) munchCall((Tree.CALL) e, null);   // 반환값 버림
      else munchExp(e);

    } else {
      throw new Error("Unsupported Stm in Codegen: " + s.getClass());
    }
  }

  private void munchMove(Tree.MOVE m) {
    if (m.dst instanceof Tree.MEM) {
      // MOVE(MEM(addr), e)  ->  sw e, off(base)
      Addr a = munchAddr(((Tree.MEM) m.dst).exp);
      Temp v = munchExp(m.src);
      emit(new OPER("sw `s0, " + a.off + "(`s1)", null, L(v, L(a.base))));

    } else if (m.dst instanceof Tree.TEMP) {
      Temp d = ((Tree.TEMP) m.dst).temp;
      if (m.src instanceof Tree.CALL) {                       // MOVE(TEMP d, CALL)
        munchCall((Tree.CALL) m.src, d);
      } else if (m.src instanceof Tree.CONST) {               // MOVE(TEMP d, CONST k)  ->  li
        emit(new OPER("li `d0, " + ((Tree.CONST) m.src).value, L(d), null));
      } else if (m.src instanceof Tree.MEM) {                 // MOVE(TEMP d, MEM(addr)) ->  lw
        Addr a = munchAddr(((Tree.MEM) m.src).exp);
        emit(new OPER("lw `d0, " + a.off + "(`s0)", L(d), L(a.base)));
      } else {                                                // MOVE(TEMP d, e) -> move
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

    } else if (e instanceof Tree.ESEQ) {               // Canon 이후엔 없어야 하지만 방어적으로
      munchStm(((Tree.ESEQ) e).stm);
      return munchExp(((Tree.ESEQ) e).exp);

    } else {
      throw new Error("Unsupported Exp in Codegen: " + e.getClass());
    }
  }

  private Temp munchBinop(Tree.BINOP b) {
    Temp t = new Temp();
    // 큰 타일 먼저: e + k, k + e, e - k  ->  addi
    if (b.binop == Tree.BINOP.PLUS && b.right instanceof Tree.CONST) {
      emit(new OPER("addi `d0, `s0, " + ((Tree.CONST) b.right).value, L(t), L(munchExp(b.left))));
      return t;
    }
    if (b.binop == Tree.BINOP.PLUS && b.left instanceof Tree.CONST) {
      emit(new OPER("addi `d0, `s0, " + ((Tree.CONST) b.left).value, L(t), L(munchExp(b.right))));
      return t;
    }
    if (b.binop == Tree.BINOP.MINUS && b.right instanceof Tree.CONST) {
      emit(new OPER("addi `d0, `s0, " + (-((Tree.CONST) b.right).value), L(t), L(munchExp(b.left))));
      return t;
    }
    // 일반 타일: op d, s0, s1
    Temp a = munchExp(b.left);
    Temp c = munchExp(b.right);
    emit(new OPER(binopName(b.binop) + " `d0, `s0, `s1", L(t), L(a, L(c))));
    return t;
  }

  // -----------------------------------------------------------------
  // 주소 타일:  MEM(e + k), MEM(k + e), MEM(e)  ->  k(base)
  // -----------------------------------------------------------------
  private static class Addr {
    final Temp base;
    final int off;
    Addr(Temp b, int o) { base = b; off = o; }
  }

  private Addr munchAddr(Tree.Exp e) {
    if (e instanceof Tree.BINOP && ((Tree.BINOP) e).binop == Tree.BINOP.PLUS) {
      Tree.BINOP b = (Tree.BINOP) e;
      if (b.right instanceof Tree.CONST) return new Addr(munchExp(b.left), ((Tree.CONST) b.right).value);
      if (b.left instanceof Tree.CONST)  return new Addr(munchExp(b.right), ((Tree.CONST) b.left).value);
    }
    if (e instanceof Tree.CONST) return new Addr(Frame.ZERO, ((Tree.CONST) e).value);
    return new Addr(munchExp(e), 0);
  }

  // -----------------------------------------------------------------
  // 함수 호출:  인자 계산 -> $a0~$a3 / 스택 -> jal -> (결과를 resOpt 로)
  // -----------------------------------------------------------------
  private Temp munchCall(Tree.CALL call, Temp resOpt) {
    // 1. 인자를 모두 Temp 로 계산
    List<Temp> argTemps = new ArrayList<Temp>();
    for (Tree.ExpList a = call.args; a != null; a = a.tail) argTemps.add(munchExp(a.head));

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
    for (int i = Frame.numArgRegs() - 1; i >= 0; i--) callDefs = L(Frame.argReg(i), callDefs);
    callDefs = L(Frame.RV2, callDefs);
    callDefs = L(Frame.RV, callDefs);
    callDefs = L(Frame.RA, callDefs);

    TempList callUses = null;
    for (int i = regArgs - 1; i >= 0; i--) callUses = L(Frame.argReg(i), callUses);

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
      default: throw new Error("unknown binop " + op);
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
      default: throw new Error("unknown relop " + rel);
    }
  }
}
```

> 강의 코드와 다른 점: `CJUMP` 의 점프 대상에 **true/false 라벨 둘 다** 넣었습니다(10장 흐름 그래프가 fall-through 쪽도 알 수 있게). `MOVE(TEMP, CALL)` 전용 타일, `CONST 0` 비교에 `$zero` 사용.

### 4-3. `CompilerMain.java` 에 추가

`// >>> STEP 3 (9장) 코드를 여기에 추가 <<<` 주석 **바로 아래**에 넣습니다.

```java
      Assem.InstrList instrs = new Codegen.Codegen(p.frame).codegen(trace.stms);
      instrs = p.frame.procEntryExit2(instrs);
      Mips.Proc proc = p.frame.procEntryExit3(instrs);

      System.out.println("=== [9] MIPS (before register allocation) ===");
      System.out.print(proc.prolog);
      for (Assem.InstrList l = proc.body; l != null; l = l.tail) {
        Assem.Instr i = l.head;
        if (i.assem.isEmpty()) continue;                       // procEntryExit2 의 sink 는 출력하지 않음
        if (i instanceof Assem.LABEL) System.out.println(i.format(tmap));
        else System.out.println("    " + i.format(tmap));
      }
      System.out.print(proc.epilog);
```

### 4-4. 컴파일 & 실행 (`Codegen\*.java` 추가)

```powershell
javac -encoding UTF-8 *.java syntaxtree\*.java visitor\*.java symbol\*.java Temp\*.java Util\*.java Tree\*.java Canon\*.java Assem\*.java Mips\*.java translate\*.java Codegen\*.java
```

```powershell
java CompilerMain programs\Factorial.java
```

### ✅ STEP 4 확인 포인트 (`Fac_ComputeFac`, 레지스터 할당 전)

```
PROCEDURE Fac_ComputeFac
L9:
    move t37, $a0
    move t38, $a1
    move t41, $s0
    ...
    li t40, 0
    li t54, 1
    blt t38, t54, L0
L1:
L2:
    bne t40, $zero, L3
L4:
    move t53, t38
    addi t55, t38, -1
    move $a0, t37
    move $a1, t55
    jal Fac_ComputeFac
    move t52, $v0
    mul t56, t53, t52
    move t39, t56
L5:
    move $v0, t39
    ...
    j L8
L0:
    li t40, 1
    j L2
L3:
    li t39, 1
    j L5
L8:
END Fac_ComputeFac
```

- [ ] `num - 1` 이 `addi …, -1` 한 줄로, 비교가 `blt` 로 나온다.
- [ ] 모든 분기 바로 다음 줄이 false 라벨이다 (`blt … L0` 다음 `L1:`).
- [ ] 호출 전에 `$a0`, `$a1` 에 인자가 들어가고, 호출 뒤 `move tN, $v0`.

---

## STEP 5. 간단 레지스터 할당 (spill-all)

### 5-1. 방법

STEP 4 의 명령어는 `t37` 같은 Temp 를 무한히 쓰지만 MIPS 레지스터는 32개뿐입니다. 가장 단순하고 확실한 방법은
**레지스터가 아닌 Temp 마다 스택 슬롯을 하나씩 주고, 명령어마다 쓰기 직전에 불러오고 계산 직후에 저장**하는 것입니다.

| 경우 | 변환 |
|---|---|
| 일반 명령어의 소스 Temp | 앞에 `lw $t8, off($fp)` (두 번째 소스는 `$t9`), 소스 자리를 `$t8`/`$t9` 로 |
| 일반 명령어의 목적 Temp | 목적 자리를 `$t8` 로, 뒤에 `sw $t8, off($fp)` |
| `move $a0, t5` (레지스터 ← Temp) | `lw $a0, off($fp)` |
| `move t5, $v0` (Temp ← 레지스터) | `sw $v0, off($fp)` |
| `move t5, t6` | `lw $t8, …` + `sw $t8, …` |
| `$sp`, `$a0`, `$v0` 등 특수 Temp | 그대로 |

예: `addi t55, t38, -1` → `lw $t8, -16($fp)` / `addi $t8, $t8, -1` / `sw $t8, -64($fp)`

**왜 안전한가:** 값이 항상 메모리(자기 프레임)에 있으므로 `jal` 이 `$t` 레지스터를 덮어써도, 재귀 호출이 있어도 값이 섞이지 않습니다.
`$t8`/`$t9` 는 한 명령어 안에서만 잠깐 씁니다. Codegen 이 만드는 명령어는 소스 Temp 가 최대 2개, 목적 Temp 가 최대 1개라서 충분합니다.

### 5-2. `RegAlloc/SimpleRegAlloc.java`

```java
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
 *  - 기계 레지스터가 아닌 Temp 하나마다 스택 슬롯 하나 (fp-12, fp-16, ...)
 *  - 명령어가 그 Temp 를 읽으면: 바로 앞에서 lw 로 $t8 / $t9 에 불러온다
 *  - 명령어가 그 Temp 에 쓰면:   $t8 에 계산하게 한 뒤 바로 뒤에서 sw 로 저장한다
 *
 *  값이 항상 메모리에 있으므로 jal 이 $t 레지스터를 덮어써도, 재귀 호출이 있어도 안전하다.
 *  결과 명령어에는 기계 레지스터 Temp 만 남으므로 Frame.regNameMap() 으로 바로 format 할 수 있다.
 */
public class SimpleRegAlloc {

  public final InstrList instrs;   // 할당이 끝난 명령어
  public final int frameSize;      // procEntryExit3 에 넘길 프레임 크기 (바이트)

  private final Map<Temp, Integer> slot = new LinkedHashMap<Temp, Integer>();
  private InstrList head, last;

  public SimpleRegAlloc(InstrList body) {
    for (InstrList l = body; l != null; l = l.tail) rewrite(l.head);
    instrs = head;
    frameSize = 8 + 4 * slot.size();      // $ra, 이전 $fp + 슬롯들
  }

  private void emit(Instr i) {
    if (last == null) head = last = new InstrList(i, null);
    else last = last.tail = new InstrList(i, null);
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

  private void load(Temp reg, Temp t) {     // lw reg, off($fp)
    emit(new OPER("lw `d0, " + offsetOf(t) + "(`s0)", L(reg), L(Frame.FP)));
  }

  private void store(Temp reg, Temp t) {    // sw reg, off($fp)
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
      } else if (dReg) {                    // move $a0, t5   ->  lw $a0, off($fp)
        load(m.dst, m.src);
      } else if (sReg) {                    // move t5, $v0   ->  sw $v0, off($fp)
        store(m.src, m.dst);
      } else {                              // move t5, t6    ->  lw $t8 / sw $t8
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
        if (Frame.isRegister(t)) { newSrc.add(t); continue; }
        if (used == scratch.length) throw new Error("too many spilled sources: " + i.assem);
        Temp r = scratch[used++];
        load(r, t);
        newSrc.add(r);
      }
      List<Temp> newDst = new ArrayList<Temp>();
      List<Temp> toStore = new ArrayList<Temp>();
      for (TempList l = i.def(); l != null; l = l.tail) {
        Temp t = l.head;
        if (Frame.isRegister(t)) { newDst.add(t); continue; }
        if (!toStore.isEmpty()) throw new Error("too many spilled destinations: " + i.assem);
        newDst.add(Frame.SCRATCH1);
        toStore.add(t);
      }
      Assem.Targets j = i.jumps();
      if (j == null) emit(new OPER(i.assem, toList(newDst), toList(newSrc)));
      else emit(new OPER(i.assem, toList(newDst), toList(newSrc), j.labels));
      for (Temp t : toStore) store(Frame.SCRATCH1, t);
    }
  }

  private static TempList L(Temp h) { return new TempList(h, null); }
  private static TempList L(Temp h, TempList t) { return new TempList(h, t); }

  private static TempList toList(List<Temp> ts) {
    TempList l = null;
    for (int k = ts.size() - 1; k >= 0; k--) l = new TempList(ts.get(k), l);
    return l;
  }
}
```

> 결과 명령어에는 기계 레지스터 Temp 만 남으므로 `Frame.regNameMap()` 하나로 format 하면 `$t8`, `$fp` … 로 출력됩니다.

---

## STEP 6. 프롤로그 · 에필로그 · 런타임 → `.s` 파일

### 6-1. 스택 프레임 (`Frame.procEntryExit3(body, frameSize)`)

```
  높은 주소
  fp+4   : 6번째 인자      ┐ 호출자가 둔 것 (incomingArg 와 일치)
  fp+0   : 5번째 인자      ┘
  fp-4   : 저장한 $ra
  fp-8   : 이전 $fp
  fp-12  : 슬롯 0          ┐ STEP 5 가 배정
  fp-16  : 슬롯 1          │
  ...                     ┘
  sp = fp - frameSize      (frameSize = 8 + 4 × 슬롯 수)
  낮은 주소
```

생성되는 코드:

```
C_m:
    sw $ra, -4($sp)
    sw $fp, -8($sp)
    move $fp, $sp          # fp = 호출 직전의 sp → 5번째 인자가 0($fp)
    addi $sp, $sp, -frameSize
    ... 할당이 끝난 본문 ...
L_done:
    move $sp, $fp
    lw $ra, -4($fp)
    lw $fp, -8($fp)
    jr $ra                 # main 은 대신 li $v0, 10 / syscall (프로그램 종료)
```

런타임 루틴 (`Frame.runtime()`, MARS syscall: 1 = print_int, 11 = print_char, 9 = sbrk, 10 = exit):

| 라벨 | 하는 일 |
|---|---|
| `_print` | `$a0` 를 정수로 출력하고 줄바꿈 |
| `_heapAlloc` | `$a0` 바이트를 sbrk 로 할당, 주소를 `$v0` 로 (MARS 힙은 0 으로 초기화되어 있음) |
| `_allocArray` | 길이 `n=$a0` → `4(n+1)` 바이트 할당, `0($v0)` 에 길이 저장 |

> 이 코드들은 STEP 1 의 `Mips/Frame.java` 에 이미 들어 있습니다 (`procEntryExit3(InstrList, int)`, `runtime()`).

### 6-2. `CompilerMain.java` 최종 버전 (파일 전체 교체)

- `java CompilerMain programs\Factorial.java out\Factorial.s` → `.s` 파일 생성
- `-v` 를 붙이면 STEP 2~4 의 중간 결과도 화면에 출력 (리포트 캡처용)
- 출력 파일 맨 앞에 `.text` / `.globl main`, `main` 이 첫 프로시저, 맨 끝에 런타임 루틴

```java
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
 *   java CompilerMain programs\Factorial.java out\Factorial.s   (.s 파일로 저장)
 *   java CompilerMain programs\Factorial.java                   (.s 를 화면에 출력)
 *   java CompilerMain -v programs\Factorial.java out\Factorial.s (단계별 중간 결과도 화면에 출력)
 */
public class CompilerMain {

  static boolean verbose = false;

  public static void main(String[] args) {
    List<String> rest = new ArrayList<String>();
    for (String a : args) {
      if (a.equals("-v")) verbose = true;
      else rest.add(a);
    }
    if (rest.isEmpty()) {
      System.out.println("usage: java CompilerMain [-v] <file.java> [out.s]");
      return;
    }
    try {
      PrintStream out = (rest.size() > 1) ? new PrintStream(rest.get(1), "UTF-8") : System.out;
      compile(rest.get(0), out);
      if (out != System.out) out.close();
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
    java.io.InputStream in = new java.io.FileInputStream(path);
    Program root = new MiniJavaParser(in).Goal();
    in.close();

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

    asm.println("    .text");
    asm.println("    .globl main");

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
        for (Tree.StmList l = linear; l != null; l = l.tail) printer.prStm(l.head);
        System.out.println("=== [8] Basic blocks (done = " + blocks.done + ") ===");
        int k = 0;
        for (Canon.StmListList b = blocks.blocks; b != null; b = b.tail) {
          System.out.println("-- block " + (k++) + " --");
          for (Tree.StmList l = b.head; l != null; l = l.tail) printer.prStm(l.head);
        }
      }
      // (주의: TraceSchedule 은 BasicBlocks 의 리스트를 직접 고치므로 블록 출력 뒤에 호출)
      Canon.TraceSchedule trace = new Canon.TraceSchedule(blocks);
      if (verbose) {
        System.out.println("=== [8] Trace scheduled ===");
        for (Tree.StmList l = trace.stms; l != null; l = l.tail) printer.prStm(l.head);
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
      if (verbose) System.out.println("=== [11] MIPS (after register allocation, frame " + ra.frameSize + " bytes) ===");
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
      if (i.assem.isEmpty()) continue;                     // procEntryExit2 의 sink 는 출력하지 않음
      if (i instanceof Assem.LABEL) out.println(i.format(map));
      else out.println("    " + i.format(map));
    }
  }
}
```

### 6-3. 컴파일 & 실행 (`RegAlloc\*.java` 추가)

```powershell
javac -encoding UTF-8 *.java syntaxtree\*.java visitor\*.java symbol\*.java Temp\*.java Util\*.java Tree\*.java Canon\*.java Assem\*.java Mips\*.java translate\*.java Codegen\*.java RegAlloc\*.java
```

```powershell
java CompilerMain programs\Factorial.java out\Factorial.s
```

### ✅ STEP 6 확인 포인트 (`out\Factorial.s` 의 앞부분)

```
    .text
    .globl main

main:
    sw $ra, -4($sp)
    sw $fp, -8($sp)
    move $fp, $sp
    addi $sp, $sp, -56
L7:
    sw $s0, -12($fp)
    ...
    li $t8, 0
    sw $t8, -44($fp)
    lw $a0, -44($fp)
    jal _heapAlloc
    sw $v0, -48($fp)
    li $t8, 10
    sw $t8, -52($fp)
    lw $a0, -48($fp)
    lw $a1, -52($fp)
    jal Fac_ComputeFac
    sw $v0, -56($fp)
    lw $a0, -56($fp)
    jal _print
    ...
    j L6
L6:
    move $sp, $fp
    lw $ra, -4($fp)
    lw $fp, -8($fp)
    li $v0, 10
    syscall

Fac_ComputeFac:
    sw $ra, -4($sp)
    sw $fp, -8($sp)
    move $fp, $sp
    addi $sp, $sp, -76
L9:
    sw $a0, -12($fp)
    sw $a1, -16($fp)
    ...
    lw $t8, -16($fp)
    lw $t9, -56($fp)
    blt $t8, $t9, L0
```

- [ ] `t숫자` 형태의 Temp 가 `.s` 파일에 하나도 없다 (`Select-String -Pattern '(?<![$\w])t\d+\b' out\Factorial.s` 결과 없음 — `$t8` 같은 레지스터는 제외하는 패턴).
- [ ] 가장 아래 슬롯 오프셋이 `-frameSize` 와 같다 (위 예: `addi $sp, $sp, -76` 과 슬롯 `-76($fp)`).
- [ ] 파일 끝에 `_print`, `_heapAlloc`, `_allocArray` 가 있다.

---

## STEP 7. MARS 로 실행하고 javac 결과와 비교

### 7-1. MARS 준비

MARS 4.5 는 원저자의 GitHub 릴리스에서 받습니다 (예전 Missouri State 대학 주소는 현재 열리지 않습니다):
`https://github.com/dpetersanderson/MARS/releases` → `Mars4_5.jar` (약 4 MB). 예: `C:\tools\Mars4_5.jar` 에 저장.

한 개 실행해 보기 (`nc` = 저작권 문구 생략, `sm` = `main` 라벨부터 시작):

```powershell
java -jar C:\tools\Mars4_5.jar nc sm out\Factorial.s
```

`3628800` 이 나오면 성공입니다. GUI 로 열어서 한 단계씩 실행(F7)하며 레지스터/메모리를 보는 것도 디버깅에 좋습니다.

### 7-2. 8개 자동 비교 스크립트 — `test_all.ps1`

`chap11` 폴더에 아래 내용으로 `test_all.ps1` 을 만듭니다. (`$mars` 경로는 본인 위치로)

```powershell
# test_all.ps1 : compare javac+java output with MARS output for programs\*.java
# (kept ASCII-only on purpose: Windows PowerShell 5.1 misreads UTF-8 scripts without BOM)
$mars = "C:\tools\Mars4_5.jar"

New-Item -ItemType Directory -Force out, build | Out-Null
$rows = @("| Program | javac lines | MARS lines | Match |", "|---|---|---|---|")

foreach ($f in Get-ChildItem programs\*.java) {
  $n = $f.BaseName

  # 1) expected: compile with javac, run with java
  javac -encoding UTF-8 -d "build\$n" $f.FullName
  $exp = @(java -cp "build\$n" $n)

  # 2) ours: CompilerMain -> .s -> MARS
  java CompilerMain $f.FullName "out\$n.s"
  $got = @(java -jar $mars nc sm "out\$n.s")

  $exp | Out-File -Encoding utf8 "out\$n.java.txt"
  $got | Out-File -Encoding utf8 "out\$n.mars.txt"

  $same = (($exp -join "`n").Trim() -eq ($got -join "`n").Trim())
  $mark = if ($same) { "O" } else { "X" }
  $rows += "| $n | $($exp.Count) | $($got.Count) | $mark |"
}

$rows | Out-File -Encoding utf8 "out\result.md"
$rows
```

실행:

```powershell
powershell -ExecutionPolicy Bypass -File .\test_all.ps1
```

`out\result.md` 에 리포트용 표가 저장되고, 각 프로그램의 실행 결과는 `out\이름.java.txt`, `out\이름.mars.txt` 로 남습니다.

> MARS 가 출력 끝에 빈 줄이나 종료 메시지를 덧붙이는 경우가 있어 비교 전에 앞뒤 공백을 잘라냅니다. 그래도 `X` 가 나오면 두 txt 파일을 열어 실제로 다른 줄을 확인하세요.

### 7-3. 리포트 표 양식

| 프로그램 | javac 출력 줄 수 | MARS 출력 줄 수 | 일치 | 비고 |
|---|---|---|---|---|
| BinarySearch | | | | |
| BinaryTree | | | | |
| BubbleSort | | | | |
| Factorial | | | | |
| LinearSearch | | | | |
| LinkedList | | | | |
| QuickSort | | | | |
| TreeVisitor | | | | 정적 디스패치 (8장 참고) |

간이 시뮬레이터 기준 예상: 앞의 7개는 일치, TreeVisitor 만 불일치.

---

## 8. 알려진 한계와 리포트에 쓸 내용

1. **정적 디스패치 (TreeVisitor 불일치의 원인)** — 명세 6.9 에 따라 `e.m()` 은 `e` 의 *정적* 타입 기준 `C_m` 으로 호출됩니다. `TreeVisitor.java` 는 `Visitor v` 에 `MyVisitor` 객체를 넣고 `v.visit(this)` 를 호출(오버라이딩)하므로 Java 와 결과가 다릅니다. 해결하려면 객체 0번 칸에 메서드 테이블(vtable) 주소를 두고 `CALL(MEM(MEM(obj) + k), …)` 로 호출해야 합니다(14장).
2. **`&&` 가 단락 평가가 아님** — 명세 6.6 대로 `BINOP(AND, …)`. 필요하면 `If` 처럼 `CJUMP` 두 개로 번역.
3. **배열 범위 검사 없음** — 슬라이드 21, 25쪽의 "(선택)".
4. **spill-all 은 느림** — 모든 값이 메모리를 거치므로 명령어 수가 많습니다. 옵션(9장)의 그래프 색칠 할당으로 개선.

---

## 9. [옵션] chap10 Liveness + chap11 레지스터 할당 (+5점)

> 조건: 제공 Liveness 소스는 그대로 써도 되지만, **제공 레지스터 할당 소스를 그대로 쓰면 가점이 없습니다.** 기본 제출물(STEP 0~7)이 MARS 에서 통과한 뒤에 시작하세요.

진행 순서:
1. **흐름 그래프** — 레포 `chap10/FlowGraph`, `chap10/Graph` 를 가져와 `Assem.Instr` 의 `use()`, `def()`, `jumps()` 로 노드/간선을 만드는 `AssemFlowGraph` 작성. `jumps()` 가 있으면 그 라벨들로, 없으면 다음 명령어로 간선. (STEP 4 에서 `CJUMP` 에 true/false 라벨을 둘 다 넣은 이유)
2. **Liveness** — 노드마다 `in = use ∪ (out − def)`, `out = ∪ 후속 노드의 in` 을 변화가 없을 때까지 반복.
3. **간섭 그래프** — 각 명령어의 def 와 그 지점의 live-out 사이에 간선 (`move a, b` 는 `a–b` 간선 제외).
4. **Color (직접 구현)** — simplify → (coalesce) → select → spill. 색 = `$t0~$t7`, `$s0~$s7` 등. 특수 Temp 는 미리 색칠(precolored).
5. **연결** — 색칠 결과로 만든 TempMap 으로 format, spill 된 Temp 만 STEP 5 방식으로 메모리에. 프레임 크기 = 8 + 4 × spill 수, 사용한 `$s` 레지스터는 callee-save 처리.
6. STEP 7 스크립트로 8개 결과가 그대로인지 다시 확인하고, 명령어 수/실행 명령 수 감소를 리포트에 비교.

---

## 10. 제출 체크리스트

- [ ] **`chap11_학번_이름.zip`** — `chap11` 폴더 안의 파일들. `*.class`, `build\` 는 빼고, `out\*.s` 와 `out\result.md` 는 넣기 권장.

```powershell
Get-ChildItem chap11 -Recurse -Filter *.class | Remove-Item
```

```powershell
Compress-Archive -Path chap11\* -DestinationPath chap11_학번_이름.zip -Force
```

- [ ] **`chap11_학번_이름.pdf`** — 리포트. 추천 목차:
  1. 구현 개요와 파이프라인
  2. Translate 규칙과 메모리 배치 (2-1 표)
  3. Canon · Basic Block · Trace 설명 (3-1 표) + 출력 예
  4. Maximal Munch 타일과 호출 규약 (4-1)
  5. 레지스터 할당 방식과 프레임 구조 (5-1, 6-1)
  6. **실행 결과 비교 표 (8개)** + MARS 실행 화면
  7. 한계와 불일치 원인 (8장)
  8. [옵션] Liveness · Coloring
  9. **AI 어시스턴트 사용 내역** — 어떤 도구를, 어느 단계에서, 어떻게 썼는지 / 그대로 쓴 부분과 직접 고친 부분 / 결과를 어떻게 검증했는지 (예: "Claude 로 설계 설명서와 예시 코드를 받아 직접 입력·수정하고, javac/MARS 결과 비교로 검증")

---

## 11. 자주 나는 오류

| 증상 | 원인 / 해결 |
|---|---|
| `class Exp is public, should be declared in a file named Exp.java` | `Tree\Exp1.java` 를 `Tree\Exp.java` 로 복사 안 함 (0-3) |
| `class EXP is public, should be declared in a file named EXP.java` | `Tree\EXPSTM.java` 안 클래스 이름 미변경 (0-4 ③) |
| `Exp.java` 를 열었더니 문장 클래스 내용 | 윈도우 대소문자 문제로 덮어써짐 → 0-3 복사 명령 그대로 다시 |
| `cannot find symbol … class Temp location: class Temp` | 0-4 ① 누락 |
| `package Symbol does not exist` | 0-4 ② 누락 |
| `cannot find symbol … class LabelList location: class Temp` | 0-4 ⑤ 누락 |
| `cannot find symbol … class EXP location: package Tree` | `Print.java`(④) 나 `Canon.java`(⑥) 에 `EXP` 남음 |
| `StmListList.java` 에서 `<html>` 관련 오류 | chap8/Canon 을 복사함 → chap9/Canon |
| `illegal character: '\ufeff'` | BOM 있는 UTF-8 로 저장됨 |
| `reference to Exp is ambiguous` | `IRTranslator` 에 `import syntaxtree.*;` 추가함 → 지우고 전체 이름 사용 |
| `too many spilled sources` (RegAlloc) | Codegen 에 소스 Temp 3개짜리 명령어를 새로 만든 경우 → 명령어를 나누거나 스크래치 레지스터 추가 |
| MARS: `"main": Symbol not found` / 시작 위치 오류 | `.globl main` 누락, 또는 `sm` 옵션 빠짐 |
| MARS: `address out of range` / `fetch address not aligned` | 슬롯 오프셋이나 frameSize 계산 오류, 또는 `jr $ra` 전에 `$ra` 복구 안 됨 → GUI 에서 한 단계씩 실행 |
| MARS: 무한 루프 | `CJUMP` 의 branch 명령 이름(`branchOp`)이나 trace 순서 확인, `-v` 출력의 `[8] Trace scheduled` 와 비교 |
| 출력은 맞는데 비교가 `X` | 줄바꿈/공백 차이 → `out\*.txt` 두 파일 직접 비교 |
