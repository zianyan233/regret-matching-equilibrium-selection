#!/usr/bin/env python3
"""Exact replay from the 3 by 3 matrix. Uses only Python's standard library."""

from fractions import Fraction as Q

A = ((0, 4, -1), (0, -1, 4), (-3, 3, 3))
ONE = (Q(1), Q(0), Q(0))
ZERO = (Q(0),) * 3
UNIFORM = (Q(1, 3),) * 3


def check(predicate, where):
    if not predicate:
        raise AssertionError(where)


def dot(a, b):
    return sum(x * y for x, y in zip(a, b))


def add(a, b):
    return tuple(x + y for x, y in zip(a, b))


def divide(a, n):
    return tuple(x / Q(n) for x in a)


def deviations(x, y):
    # Compute utility independently using the joint distribution.
    u = sum(x[i] * y[j] * A[i][j] for i in range(3) for j in range(3))
    rows = tuple(dot(row, y) for row in A)
    cols = tuple(dot(x, col) for col in zip(*A))
    check(dot(x, rows) == u == dot(y, cols), "payoff sign / orientation")
    return tuple(r - u for r in rows), tuple(u - c for c in cols)


def match(signed, t):
    avg = divide(signed, t)
    positive = tuple(max(Q(0), a) for a in avg)
    mass = sum(positive)
    return (divide(positive, mass) if mass else UNIFORM), mass


def show(v):
    return "(" + ", ".join(map(str, v)) + ")"


def run(p, rounds):
    x = UNIFORM
    y = (Q(2, 3), (3 * p + 1) / 15, (4 - 3 * p) / 15)
    first = x + y
    check(min(first) > 0 and sum(x) == sum(y) == 1, "initial simplex")
    target = (p, 1 - p, Q(0)) + ONE
    rx, ry = ZERO, ZERO
    totals = ZERO + ZERO
    for t in range(1, rounds + 1):
        check(sum(x) == sum(y) == 1 and min(x + y) >= 0, (p, t, "simplex"))
        dr, dc = deviations(x, y)
        if t > 1:
            check(max(dr) == max(dc) == 0, (p, t, "profitable deviation"))
        totals = add(totals, x + y)
        means = divide(totals, t)
        expected = tuple(b + (a - b) / t for a, b in zip(first, target))
        check(means == expected, (p, t, "average strategy"))
        rx, ry = add(rx, dr), add(ry, dc)
        n = t - 1
        check(rx == (p, 1 - p, -1 - 3 * n), (p, t, "row scores"))
        check(ry == (1, -2 - n * (5 * p - 1), -2 - n * (4 - 5 * p)),
              (p, t, "column scores"))
        x, mx = match(rx, t)
        y, my = match(ry, t)
        check(mx == my == Q(1, t), (p, t, "positive mass"))
        check(x + y == target, (p, t, "next play"))
    print(f"p={p}  y1={show(first[3:])}  x2={show(x)}  y2={show(y)}  "
          f"mean(x_1) at T={rounds} is {means[0]}")
    return first, target


def main():
    parameters = (Q(1, 5), Q(1, 3), Q(1, 2), Q(2, 3), Q(4, 5))
    rounds = 120
    cases = [run(p, rounds) for p in parameters]
    check(len({s[:3] for s, _ in cases}) == 1, "same initial row")
    check(len({e for _, e in cases}) == len(cases), "different selections")
    check(cases[1][0][3:] == divide((10, 2, 3), 15), "first witness")
    check(cases[3][0][3:] == divide((10, 3, 2), 15), "second witness")
    print(f"PASS  {len(cases)} full-support starts, {rounds} rounds each, exact fractions")
    print("All expected averages, signed regrets, positive masses and next plays agree.")
    print("The induction for arbitrary horizons and real p is checked in Lean.")


if __name__ == "__main__":
    main()
