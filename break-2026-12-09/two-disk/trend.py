"""Orbit of the origin for radii approaching the threshold from below, and at the threshold.
r^2 = r_c^2 - 1/den, r_c^2 = (7 + sqrt5)/2. Cap: 20,000,000 points (about 3 GB of memory)."""
import sys, time
sys.path.insert(0, '.')
from orbit import orbit_size
cap = 20_000_000; origin = (0, 0, 0, 0)
def line(label, num, den):
    t = time.time(); n = orbit_size(origin, num, den, cap)
    print(f'{label}: ' + (f'{n} points (closed)' if n else f'more than {cap} points, still growing'), f'[{time.time() - t:.0f} s]', flush=True)
for den in (10, 20, 50, 100, 200, 300, 500, 700, 1000, 2000):
    line(f'r^2 = r_c^2 - 1/{den}', 1, den)
line('r^2 = r_c^2 exactly', 0, 1)
