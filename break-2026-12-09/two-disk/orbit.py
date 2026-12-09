"""Attack B on the two-disk claim: exact orbits, no rounding.
Setup as in the claim's Lean statement and in Hearn, Kretschmer, Rokicki, Streeter, Vergo (arXiv:2302.12950):
closed disks of radius r about -1 and 1; a generator turns its disk clockwise by a fifth of a turn and fixes
every point outside. Points are elements of Z[zeta], zeta = exp(2 pi i / 5), stored as 4 integers
(c0 + c1 zeta + c2 zeta^2 + c3 zeta^3). 2|w|^2 = P + R sqrt5 with integers P, R, so "inside the closed
disk" is an exact sign test of u + v sqrt5. r^2 = (7 + sqrt5)/2 - shift, shift = num/den a rational.
The orbit of a point under the group = closure under the two generators and their inverses."""
import sys, itertools
from collections import deque
def mul_zeta(w):      c0, c1, c2, c3 = w; return (-c3, c0 - c3, c1 - c3, c2 - c3)
def mul_zeta_inv(w):  c0, c1, c2, c3 = w; return (c1 - c0, c2 - c0, c3 - c0, -c0)
def sign_u_v_sqrt5(u, v):            # sign of u + v*sqrt(5), exact
    if u >= 0 and v >= 0: return 0 if (u == 0 and v == 0) else 1
    if u <= 0 and v <= 0: return -1
    a, b = u * u, 5 * v * v          # opposite signs
    if a == b: return 0
    return (1 if a > b else -1) if u > 0 else (1 if b > a else -1)
def inside(w, num, den):             # |w|^2 <= (7 + sqrt5)/2 - num/den  (closed disk)
    c0, c1, c2, c3 = w
    S0 = c0*c0 + c1*c1 + c2*c2 + c3*c3
    S1 = c0*c1 + c1*c2 + c2*c3
    S2 = c0*c2 + c1*c3 + c0*c3
    P, R = 2*S0 - S1 - S2, S1 - S2    # 2|w|^2 = P + R sqrt5
    return sign_u_v_sqrt5((P - 7) * den + 2 * num, (R - 1) * den) <= 0
def moves(z, num, den):
    out = []
    for c in (-1, 1):
        w = (z[0] - c, z[1], z[2], z[3])
        if inside(w, num, den):
            for f in (mul_zeta_inv, mul_zeta):          # clockwise fifth-turn and its inverse
                v = f(w); out.append((v[0] + c, v[1], v[2], v[3]))
    return out
def orbit_size(z0, num, den, cap):
    seen = {z0}; q = deque([z0])
    while q:
        z = q.popleft()
        for v in moves(z, num, den):
            if v not in seen:
                seen.add(v); q.append(v)
                if len(seen) > cap: return None
    return len(seen)
if __name__ == '__main__':
    cap = int(sys.argv[1]) if len(sys.argv) > 1 else 300000
    # self-test: zeta^5 = 1, and the paper's point E = zeta - zeta^2 has |E + 1| = r exactly
    w = (3, -1, 4, 1)
    for _ in range(5): w = mul_zeta(w)
    assert w == (3, -1, 4, 1) and mul_zeta_inv(mul_zeta(w)) == w
    E1 = (1, 1, -1, 0)                                   # E + 1
    assert inside(E1, 0, 1) and not inside(E1, 1, 10**12), 'E + 1 must lie exactly on the circle'
    print('self-test ok: |E + 1| equals the radius exactly')
    origin = (0, 0, 0, 0)
    for label, num, den in [('r^2 = r_c^2 - 1/10', 1, 10), ('r^2 = r_c^2 - 1/100', 1, 100), ('r^2 = r_c^2 - 1/1000', 1, 1000),
                            ('r^2 = r_c^2 - 1/10^6', 1, 10**6), ('r^2 = r_c^2 - 1/10^9', 1, 10**9),
                            ('r^2 = r_c^2 exactly', 0, 1), ('r^2 = r_c^2 + 1/10^9', -1, 10**9), ('r^2 = r_c^2 + 1/1000', -1, 1000)]:
        n = orbit_size(origin, num, den, cap)
        print(f'{label:24s} orbit of the origin: ' + (f'{n} points (closed)' if n else f'more than {cap} points, still growing'))
        sys.stdout.flush()
