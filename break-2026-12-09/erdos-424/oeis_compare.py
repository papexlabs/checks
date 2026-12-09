"""Compare terms.txt (written by hof) with the OEIS table of A005244.
usage: curl -sL https://oeis.org/A005244/b005244.txt -o b005244.txt ; ./hof 1000000 ; python3 oeis_compare.py"""
o = [int(l.split()[1]) for l in open('b005244.txt') if l.strip() and not l.startswith('#')]
m = [int(l) for l in open('terms.txt')]
n = min(len(o), len(m))
print('OEIS terms:', len(o), '| ours kept:', len(m), '| compared:', n, '| equal:', o[:n] == m[:n], '| last compared term:', o[n - 1])
