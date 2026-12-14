from subprocess import check_output
import sys

loop, rows = sys.argv[1:]
for n in range(1, 65):
    args = [str(n), "-5", "9", "42"]
    first = check_output([loop, *args], text=True)
    second = check_output([rows, *args], text=True)
    assert first == second, n
    result = first.split("Result:\n")[1].splitlines()
    assert len(result) == n
    for i, line in enumerate(result):
        expected = [0] * n
        expected[i] = expected[n - 1 - i] = 1
        assert list(map(int, line.split())) == expected, (n, i)
print("loop and rows: 64 sizes OK")
