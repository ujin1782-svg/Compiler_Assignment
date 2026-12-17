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
