from pathlib import Path
from subprocess import run, check_output
from tempfile import TemporaryDirectory

# Подставляем новые слова только во временную копию исходника.
original = Path("part1/sum.s").read_text()
line = next(s for s in original.splitlines() if ".word " in s)
assert check_output(["bin/sum"]) == b"4131\n"
with TemporaryDirectory() as tmp:
    path = Path(tmp)
    for data in ([0] * 10, [4096] * 10, [4095] * 10, list(range(10)),
                 [1] + [2] * 9, [2] * 9 + [4095]):
        words = "    .word " + ", ".join(map(str, data))
        (path / "sum.s").write_text(original.replace(line, words, 1))
        run(["as", "--64", "sum.s", "-o", "sum.o"], cwd=path, check=True)
        run(["ld", "sum.o", "-o", "sum"], cwd=path, check=True)
        expected = sum(x for x in data if x % 2)
        assert check_output(["./sum"], cwd=path, text=True) == f"{expected}\n"
print("sum: 7 cases OK")

for n in range(1, 34):
    for lo, hi in [(-5, 9), (2, 2), (-2147483648, 2147483647)]:
        args = ["bin/matrix", str(n), str(lo), str(hi), "42"]
        lines = check_output(args, text=True).splitlines()
        assert len(lines) == 2*n + 2 and lines[0] == "Input:"
        assert lines[n+1] == "Result:"
        for i in range(n):
            row = list(map(int, lines[1+i].split()))
            assert len(row) == n and all(lo <= x <= hi for x in row)
            result = list(map(int, lines[n+2+i].split()))
            assert result == [int(i == j or i+j == n-1) for j in range(n)]
print("matrix: 99 cases OK")

bad = ["", "0 0 1", "-3 1 3", "3 4 1", "2 0 x", "1 0 2147483648",
       "2 -2147483649 0", "3 2 3 -1", "2147483648 1 1", "1 0 0 42 extra"]
for args in bad:
    p = run(["bin/matrix", *args.split()], capture_output=True)
    assert p.returncode == 1 and p.stderr and not p.stdout, args
print("invalid input: 10 cases OK")
