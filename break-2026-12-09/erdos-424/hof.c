/* Hofstadter's set (Erdős problem 424), exactly as the claim's Lean definition states it:
   the smallest set of naturals containing 2 and 3 and containing a*b-1 for members a != b.
   Membership of m depends only on smaller members (a,b >= 2 gives a*b-1 > max(a,b)), so one
   ascending pass is exact up to N. Prints the first terms, the residues mod 3, and the
   proportion of members below powers of ten. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
int main(int argc, char **argv) {
    uint64_t N = argc > 1 ? strtoull(argv[1], 0, 10) : 100000000ULL;
    uint8_t *in = calloc(N + 2, 1);
    uint32_t *mem = malloc(sizeof(uint32_t) * (N * 7 / 10 + 16)); /* members so far, ascending */
    uint64_t cnt = 0, res[3] = {0, 0, 0};
    in[2] = in[3] = 1;
    uint64_t next = 10;
    FILE *terms = fopen("terms.txt", "w");
    for (uint64_t b = 2; b <= N; b++) {
        if (b == next) { printf("below %llu: %llu members, proportion %.9f\n", (unsigned long long)b, (unsigned long long)cnt, (double)cnt / (double)b); next *= 10; }
        if (!in[b]) continue;
        if (cnt < 10000) fprintf(terms, "%llu\n", (unsigned long long)b);
        res[b % 3]++;
        /* pairs (a, b) with a < b, both members: mark a*b-1 */
        uint64_t lim = (N + 1) / b;
        for (uint64_t i = 0; i < cnt && mem[i] <= lim; i++) in[(uint64_t)mem[i] * b - 1] = 1;
        mem[cnt++] = (uint32_t)b;
    }
    fclose(terms);
    printf("up to %llu inclusive: %llu members, proportion of members m <= N: %.9f\n", (unsigned long long)N, (unsigned long long)cnt, (double)cnt / (double)N);
    printf("residues mod 3 of members: 0 -> %llu, 1 -> %llu, 2 -> %llu\n", (unsigned long long)res[0], (unsigned long long)res[1], (unsigned long long)res[2]);
    return 0;
}
