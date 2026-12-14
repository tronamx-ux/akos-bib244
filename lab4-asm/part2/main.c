#include "diagonal.h"
#include <errno.h>
#include <inttypes.h>
#include <limits.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

static int number(const char *s, intmax_t low, intmax_t high, intmax_t *out)
{
    char *end;
    errno = 0;
    intmax_t value = strtoimax(s, &end, 10);
    if (errno || end == s || *end || value < low || value > high)
        return 0;
    *out = value;
    return 1;
}

static int32_t sample(int32_t low, int32_t high)
{
    // В glibc rand() даёт 31 бит. Ещё один берём из второго вызова.
    const uint64_t range = (uint64_t)((int64_t)high - low + 1);
    const uint64_t total = UINT64_C(1) << 32;
    const uint64_t limit = total - total % range;
    uint32_t x;
    do {
        x = (uint32_t)rand() << 1;
        x |= (uint32_t)rand() & 1u;
    } while (x >= limit);
    return (int32_t)((int64_t)low + (int64_t)(x % range));
}

static void print_matrix(size_t n, int32_t a[n][n])
{
    for (size_t i = 0; i < n; ++i) {
        for (size_t j = 0; j < n; ++j)
            printf("%" PRId32 "%c", a[i][j], j + 1 == n ? '\n' : ' ');
    }
}

int main(int argc, char **argv)
{
    intmax_t size, low, high, seed = (unsigned)time(NULL);
    if ((argc != 4 && argc != 5) ||
        !number(argv[1], 1, INTMAX_MAX, &size) ||
        !number(argv[2], INT32_MIN, INT32_MAX, &low) ||
        !number(argv[3], INT32_MIN, INT32_MAX, &high) || low > high ||
        (argc == 5 && !number(argv[4], 0, UINT_MAX, &seed))) {
        fprintf(stderr, "Usage: %s N MIN MAX [SEED]\n", argv[0]);
        return 1;
    }

    size_t n = (size_t)size;
    if (n > SIZE_MAX / sizeof(int32_t) / n) {
        fprintf(stderr, "Matrix size overflow\n");
        return 1;
    }
    int32_t (*a)[n] = malloc(n * sizeof *a);
    if (!a) {
        perror("malloc");
        return 1;
    }

    srand((unsigned)seed);
    for (size_t i = 0; i < n; ++i)
        for (size_t j = 0; j < n; ++j)
            a[i][j] = sample((int32_t)low, (int32_t)high);

    puts("Input:");
    print_matrix(n, a);
    diagonals(n, a);
    puts("Result:");
    print_matrix(n, a);
    free(a);
    return 0;
}
