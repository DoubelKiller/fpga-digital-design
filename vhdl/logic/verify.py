"""Portfolio checks for selected handwritten DTU 02138 equations, sets 1 and 2."""
import unittest
from itertools import product


def bits(count):
    return product((0, 1), repeat=count)


def nand(*inputs):
    return int(not all(inputs))


def lut_pair(a, b, c, d):
    # The first LUT's most significant address line is tied low.
    g = (0, 1, 1, 1)[2*a+b]
    return (0, 1, 0, 0, 1, 1, 1, 0)[4*g+2*c+d]


def excess_three(n):
    x3, x2, x1, x0 = (n >> i & 1 for i in (3, 2, 1, 0))
    y0 = 1 - x0
    y1 = ((1-x0) & (1-x1)) | (x0 & x1)
    y2 = ((1-x2) & (x0 | x1)) | ((1-x0) & (1-x1) & x2)
    y3 = x3 | (x2 & (x0 | x1))
    return 8*y3 + 4*y2 + 2*y1 + y0


class LogicChecks(unittest.TestCase):
    def test_vote(self):
        for c, k, l, x in bits(4):
            vote = c*k | c*l | c*x | k*l | k*x | l*x
            self.assertEqual(vote, int(c+k+l+x >= 2))

    def test_parity(self):
        for x, y, z in bits(3):
            f = nand(nand(1-x, 1-y, 1-z), nand(1-x, y, z),
                     nand(x, 1-y, z), nand(x, y, 1-z))
            self.assertEqual(f, int((x+y+z) % 2 == 0))

    def test_decimal_map(self):
        # Set 1 Eq. 6 includes 1. This test tracks that table, not primality.
        for n in range(10):
            n3, n2, n1, n0 = (n >> i & 1 for i in (3, 2, 1, 0))
            f = (1-n3)*n0 | (1-n2)*n1
            self.assertEqual(f, int(n in {1, 2, 3, 5, 7}))

    def test_lut(self):
        for a,b,c,d in bits(4):
            table = (a & (1-d)) | (b & ((1-c)|(1-d))) | ((1-b) & (1-c) & d)
            minimal = ((1-d) & (a|b)) | ((1-c) & d)
            self.assertEqual((minimal, lut_pair(a,b,c,d)), (table, table))

    def test_critical_path(self):
        for a,b,c,d in bits(4):
            original = ((a | (1-b)) & ((1-c) | d)) | (c | d)
            reduced = a | (1-b) | c | d
            self.assertEqual(original, reduced)

    def test_cmos(self):
        for a,b,c in bits(3):
            self.assertEqual(((1-c) & (1-b)) | ((1-b) & c), 1-b)

    def test_digits(self):
        for digit in range(10):
            self.assertEqual(excess_three(digit), digit + 3)

    def test_latch(self):
        for d,c,q in bits(3):
            original = d*c | (1-c)*q
            guarded = original | d*q
            self.assertEqual((original, guarded), (d,d) if c else (q,q))


if __name__ == "__main__":
    unittest.main(verbosity=2)
