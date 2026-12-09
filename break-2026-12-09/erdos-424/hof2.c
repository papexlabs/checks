/* Same set as hof.c, for large N: one bit per number; only members a <= sqrt(N+1) are kept as
   multipliers, because a pair a < b with a*b-1 <= N has a <= sqrt(N+1). Exact up to N. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <math.h>
static uint64_t *bits;
#define GET(i) ((bits[(i) >> 6] >> ((i) & 63)) & 1ULL)
#define SET(i) (bits[(i) >> 6] |= 1ULL << ((i) & 63))
int main(int argc, char **argv) {
    uint64_t N = strtoull(argv[1], 0, 10);
    bits = calloc((N >> 6) + 2, 8);
    uint64_t root = (uint64_t)sqrt((double)N) + 2;
    uint32_t *mem = malloc(sizeof(uint32_t) * (root + 16));
    uint64_t nmem = 0, cnt = 0, bad = 0, next = 10;
    SET(2); SET(3);
    for (uint64_t b = 2; b <= N; b++) {
        if (b == next) { printf("below %llu: %llu members, proportion %.9f\n", (unsigned long long)b, (unsigned long long)cnt, (double)cnt / (double)b); fflush(stdout); next *= 10; }
        if (!GET(b)) continue;
        cnt++;
        if (b % 3 == 1) bad++;
        uint64_t lim = (N + 1) / b;
        for (uint64_t i = 0; i < nmem && mem[i] <= lim; i++) SET((uint64_t)mem[i] * b - 1);   /* mem[i] < b always: b is appended after */
        if (b <= root) mem[nmem++] = (uint32_t)b;
    }
    printf("up to %llu inclusive: %llu members, proportion %.9f; members congruent to 1 mod 3: %llu\n", (unsigned long long)N, (unsigned long long)cnt, (double)cnt / (double)N, (unsigned long long)bad);
    return 0;
}
