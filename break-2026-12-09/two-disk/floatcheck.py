"""Independent re-count of two orbit sizes with ordinary complex floating point (a different
representation from orbit.py's exact integers). Points are keyed by rounding to 9 decimals; a point
closer than 1e-7 to a circle would make the float test unreliable, so that is counted and reported."""
import cmath, math, sys
from collections import deque
rc2 = 3 + (1 + math.sqrt(5)) / 2
rot = cmath.exp(-2j * math.pi / 5)
def orbit(shift, cap=10**6):
    r2 = rc2 - shift; near = 0
    key = lambda z: (round(z.real, 9), round(z.imag, 9))
    seen = {key(0j)}; q = deque([0j])
    while q:
        z = q.popleft()
        for c in (-1, 1):
            d2 = abs(z - c) ** 2
            if abs(d2 - r2) < 1e-7: near += 1
            if d2 <= r2:
                for f in (rot, rot.conjugate()):
                    v = c + f * (z - c); k = key(v)
                    if k not in seen:
                        seen.add(k); q.append(v)
                        if len(seen) > cap: return None, near
    return len(seen), near
for den in (10, 20, 50, 100):
    n, near = orbit(1 / den); print(f'shift 1/{den}: {n} points; boundary-close tests: {near}')
