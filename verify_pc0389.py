#!/usr/bin/env python3
"""Check Born–Infeld identities by exact polynomial arithmetic.

This verifies algebraic identities. Existence and convergence at the
charge require the analytic argument.
"""
from collections import defaultdict


class Poly(dict):
    """Integer coefficients with sorted words as monomials."""

    def __init__(self, terms):
        if isinstance(terms, int):
            terms = {"": terms}
        super().__init__((m, c) for m, c in terms.items() if c)

    def __add__(self, other):
        out = defaultdict(int, self)
        for mon, c in Poly(other).items():
            out[mon] += c
        return Poly(out)

    __radd__ = __add__

    def __neg__(self):
        return Poly({m: -c for m, c in self.items()})

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        out = defaultdict(int)
        other = Poly(other)
        for m, c in self.items():
            for n, d in other.items():
                out["".join(sorted(m+n))] += c*d
        return Poly(out)

    __rmul__ = __mul__

    def __pow__(self, exp):
        result = Poly(1)
        for _ in range(exp):
            result *= self
        return result

    def reduce_squares(self, rules):
        value = self
        for char, square in rules:
            out = Poly(0)
            for m, c in value.items():
                count = m.count(char) // 2
                out += Poly({m.replace(char, "", 2*count): c}) * square**count
            value = out
        return value


def symbols(names):
    return tuple(Poly({c: 1}) for c in names)


def scale(c, u):
    return tuple(c*x for x in u)


def add(u, v):
    return tuple(x+y for x, y in zip(u, v))


def sub(u, v):
    return add(u, scale(-1, v))


def dot(u, v):
    return sum(x*y for x, y in zip(u, v))


def sq(u):
    return dot(u, u)


def cross(u, v):
    return tuple(u[i-2]*v[i-1] - u[i-1]*v[i-2] for i in range(3))


def mat(w, x):
    return add(scale(1-sq(w), x), scale(dot(w, x), w))


def verify(label, residual, rules=()):
    parts = residual if isinstance(residual, tuple) else (residual,)
    for i, part in enumerate(parts):
        rem = part.reduce_squares(rules)
        if rem:
            raise ArithmeticError((label, i, next(iter(rem.items()))))
    print("PASS", label)


def main():
    d, b, w = symbols("xyz"), symbols("ijk"), symbols("uvw")
    ref, n = symbols("XYZ"), symbols("IJK")
    h, g, f = symbols("hgf")
    p = cross(d, b)
    s = 1 + sq(d)
    h2 = s + sq(b) + sq(p)
    a = cross(w, d)
    g2 = 1 + dot(d, mat(w, d))
    f2 = 1 + dot(ref, mat(w, ref))
    verify("Lagrange identity", g2 - s + sq(a))

    # Constitutive numerators are h E and h H.
    e = sub(scale(1+sq(b), d), scale(dot(d, b), b))
    m = sub(scale(s, b), scale(dot(d, b), d))
    verify("Poynting vector", sub(cross(e, m), scale(h2, p)))
    verify("stress symmetry", add(cross(e, d), cross(m, b)))
    stress = add(scale(dot(d, n), e), scale(dot(b, n), m))
    gram = add(scale(dot(d, n), d), scale(dot(b, n), b))
    gram = add(gram, sub(scale(sq(p), n), scale(dot(p, n), p)))
    verify("stress decomposition", sub(stress, gram))
    lhs = cross(add(e, scale(h, cross(w, b))), sub(m, scale(h, a)))
    rhs = h2*(dot(p, n) + dot(w, p)*dot(w, n))
    rhs += h*(dot(w, e)*dot(d, n) + dot(w, m)*dot(b, n)
              - (dot(e, d)+dot(m, b))*dot(w, n))
    verify("moving surface flux", dot(lhs, n)-rhs, [("h", h2)])

    # Leading angular traces. Here d, b, w represent d, beta, v.
    cofactor = add(scale(dot(b, n), a), scale(dot(d, n), cross(b, w)))
    cofactor = add(cofactor, scale(dot(w, n), p))
    verify("limiting stress identity", sub(scale(dot(w, p), n), cofactor))
    radius2 = g2-1
    verify("limiting support value", sq(d)*radius2 + sq(cross(d, a)) - sq(d)**2)
    verify("limiting force direction", sub(add(d, cross(w, a)), mat(w, d)))

    # Clear the positive factor g at B = (w cross D) / g.
    verify("profile Hamiltonian", s*g2 + sq(a) + sq(cross(d, a)) - s**2)
    verify("profile electric field",
           sub(sub(scale(g2+sq(a), d), scale(dot(d, a), a)), scale(s, d)))
    verify("profile magnetic field", scale(dot(d, a), d))
    verify("magnetic tangency", dot(a, mat(w, d)))

    # The two supporting inequalities after scaling by positive factors.
    r = sub(scale(s, b), scale(h, a))
    gap = 2*s**2*h*(h-dot(w, p)-g)
    squares = s*(s-g*h)**2 + sq(r) + sq(cross(d, r))
    verify("magnetic squares", gap-squares, [("h", h2), ("g", g2)])
    z = sub(scale(f, d), scale(g, ref))
    gap = 2*f*g*(g*f - 1 - dot(d, mat(w, ref)))
    verify("electric squares", gap - (f-g)**2 - dot(z, mat(w, z)),
           [("g", g2), ("f", f2)])

    alpha, beta = symbols("AB")
    gap = 2*(1-dot(w, n)-alpha*beta)
    verify("inverse gamma gap", gap - sq(sub(w, n)) - (alpha-beta)**2,
           [("A", 1-sq(w)), ("B", 1-sq(n))])

    # Frozen Hessian in direction (ref,n), scaled by h^3.
    dp = add(cross(ref, b), cross(d, n))
    ddp = scale(2, cross(ref, n))
    speed = sq(ref)+sq(n)+sq(dp)
    pairing = dot(d, ref)+dot(b, n)+dot(p, dp)
    hessian = h2*(speed+dot(p, ddp))-pairing**2
    corrected = hessian-h2*dot(p, ddp)
    # Include the constant coordinate in (1,D,B,P).
    x, y = (Poly(1),)+d+b+p, (Poly(0),)+ref+n+dp
    gram = sum((x[i]*y[j]-x[j]*y[i])**2
               for j in range(len(x)) for i in range(j))
    verify("frozen Hessian squares", corrected-gram)


if __name__ == "__main__":
    main()
