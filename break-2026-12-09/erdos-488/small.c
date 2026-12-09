/* Attack B on Erdős 488, part 2: is the upstream statement false already for a small set?
   For EVERY set A of integers in [2, M] (all 2^(M-1)-1 non-empty subsets), with B = multiples of A:
   d(x) = |B ∩ [1,x]| / x for x >= max A. Since |B ∩ [1,x+L]| = |B ∩ [1,x]| + dL (L = lcm A, d = density),
   every later d(x) lies between a first-period value and d. So
       sup_{m>n>=max A} d(m)/d(n)  <=  max(hi, d) / min(lo, d),   hi/lo = max/min of d(x), max A <= x <= max A + L.
   Prints the largest such upper bound over all sets, as an exact fraction, and the set that gives it. */
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>
typedef unsigned __int128 u128;
static uint64_t gcd(uint64_t a, uint64_t b) { while (b) { uint64_t t = a % b; a = b; b = t; } return a; }
int main(int argc, char **argv) {
    int M = atoi(argv[1]);
    uint64_t Lmax = 1; for (int a = 2; a <= M; a++) Lmax = Lmax / gcd(Lmax, a) * a;
    uint8_t *s = malloc(Lmax + M + 2);
    /* best bound as fraction bn/bd (bn = hiN*loD, bd = hiD*loN) */
    u128 bn = 0, bd = 1; uint32_t bmask = 0; uint64_t sets = 0;
    for (uint32_t mask = 1; mask < (1u << (M - 1)); mask++) {
        uint64_t L = 1; int mx = 0;
        for (int a = 2; a <= M; a++) if (mask >> (a - 2) & 1) { L = L / gcd(L, a) * a; mx = a; }
        uint64_t H = mx + L;
        memset(s, 0, H + 1);
        for (int a = 2; a <= M; a++) if (mask >> (a - 2) & 1) for (uint64_t j = a; j <= H; j += a) s[j] = 1;
        uint64_t c = 0, cL = 0;
        for (uint64_t x = 1; x <= L; x++) cL += s[x];            /* density d = cL / L */
        uint64_t hiN = cL, hiD = L, loN = cL, loD = L;
        for (uint64_t x = 1; x <= H; x++) {
            c += s[x];
            if (x < (uint64_t)mx) continue;
            if ((u128)c * hiD > (u128)hiN * x) { hiN = c; hiD = x; }
            if ((u128)c * loD < (u128)loN * x) { loN = c; loD = x; }
        }
        u128 n = (u128)hiN * loD, d = (u128)hiD * loN;
        if (n * bd > bn * d) { bn = n; bd = d; bmask = mask; }
        sets++;
    }
    printf("M = %d: %llu sets, largest upper bound on d(m)/d(n) = %.6f ; twice-rule broken by none: %s\n", M,
           (unsigned long long)sets, (double)bn / (double)bd, (bn < 2 * bd) ? "yes" : "NO");
    printf("  set giving it: {"); for (int a = 2; a <= M; a++) if (bmask >> (a - 2) & 1) printf(" %d", a); printf(" }\n");
    return 0;
}
