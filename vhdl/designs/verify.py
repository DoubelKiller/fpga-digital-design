"""New executable checks for the team's DTU 02138 design exercises.

All checks run on a host. They verify the binary functions, not physical delays.
"""

from itertools import product
import unittest


def ripple4(a, b, carry):
    """Four full adders, least significant bit first."""
    result = 0
    for bit in range(4):
        x, y = (a >> bit) & 1, (b >> bit) & 1
        result |= (x ^ y ^ carry) << bit
        carry = (x & y) | (x & carry) | (y & carry)
    return result, carry


def carry_select8(a, b, carry_in):
    """Set 3, exercise 12. Model the mux selecting both upper sum and carry."""
    upper0 = ripple4(a >> 4, b >> 4, 0)
    upper1 = ripple4(a >> 4, b >> 4, 1)
    lower, select = ripple4(a & 15, b & 15, carry_in)
    upper, carry_out = (upper0, upper1)[select]
    return (upper << 4) | lower, carry_out


# Set 4, figures 8, 11 and 15. Rows are (Moore output, next on 0, next on 1).
# The labels follow the figures. Encoding 101 has no row in figure 11.
DETECTOR = {
    0: (0, 0, 1),
    1: (0, 2, 1),
    2: (0, 2, 3),
    3: (0, 4, 1),
    4: (0, 4, 5),
    5: (1, 4, 1),
}

ORIGINAL = {
    0: (0, 0, 4),
    1: (0, 0, 6),
    2: (1, 1, 0),
    3: (1, 3, 2),
    4: (1, 3, 2),
    6: (0, 0, 7),
    7: (0, 0, 7),
}

REPORTED = {
    0: (0, 0, 3),
    1: (0, 0, 6),
    2: (1, 1, 0),
    3: (1, 3, 2),
    6: (0, 0, 6),
}


# New four-state version. Keep the lowest original label for each class.
MINIMAL = {
    0: (0, 0, 3),
    1: (0, 0, 1),
    2: (1, 1, 0),
    3: (1, 3, 2),
}


def equivalent_states(machine):
    """Split each block until no binary input distinguishes states in it."""
    blocks = {frozenset(machine)}
    while True:
        owner = {state: block for block in blocks for state in block}
        groups = {}
        for state, (output, on_zero, on_one) in machine.items():
            signature = (owner[state], output, owner[on_zero], owner[on_one])
            groups.setdefault(signature, set()).add(state)
        refined = {frozenset(group) for group in groups.values()}
        if refined == blocks:
            return {tuple(sorted(block)) for block in blocks}
        blocks = refined


class DesignChecks(unittest.TestCase):
    def test_carry_select(self):
        """Check all 131,072 operand and carry combinations."""
        for a, b, cin in product(range(256), range(256), (0, 1)):
            total = a + b + cin
            self.assertEqual(carry_select8(a, b, cin), (total & 255, total >> 8),
                             (a, b, cin))

    def test_karnaugh_maps(self):
        """Set 3, figures 1 and 2. Compare only the specified cells in each map."""
        x_rows = ["1011", "ddd0", "d000", "1dd1"]
        y_rows = ["0010", "0dd0", "1d1d", "00d0"]
        gray = [(0, 0), (0, 1), (1, 1), (1, 0)]
        for row, (c, d) in enumerate(gray):
            for col, (a, b) in enumerate(gray):
                x = ((1 - a) & (1 - b)) | (a & (1 - d))
                y = (a & b) | (c & d)
                for value, table in ((x, x_rows), (y, y_rows)):
                    expected = table[row][col]
                    if expected != "d":
                        self.assertEqual(value, int(expected), (a, b, c, d))

    def test_xor_network(self):
        """Set 3, exercise 14. Compare direct XORs with the c-controlled muxes."""
        for a, b, c in product((0, 1), repeat=3):
            direct = (a ^ b ^ c, a ^ c, b ^ c)
            if_zero = (a ^ b, a, b)
            if_one = (1 - (a ^ b), 1 - a, 1 - b)
            self.assertEqual((if_zero, if_one)[c], direct, (a, b, c))

    def test_mux_network(self):
        """Set 3, exercise 15. Compare both mux networks to the three products."""
        for a, b, c, d, e in product((0, 1), repeat=5):
            direct = ((1 - a) & b & (1 - e)) | (a & c & (1 - e)) | ((1 - c) & d & e)
            gated_d = (1 - c) & d
            cascade = ((b, c)[a], gated_d)[e]
            four_way = (b, gated_d, c, gated_d)[2 * a + e]
            self.assertEqual((cascade, four_way), (direct, direct), (a, b, c, d, e))

    def test_controller(self):
        """Set 4, figures 2 and 3. Check both next-state bits and the Moore output."""
        # Index is the present two-bit code. Each row gives next(0), next(1), y.
        table = [(1, 0, 0), (1, 2, 1), (3, 3, 1), (0, 0, 0)]
        for code, a in product(range(4), (0, 1)):
            hi, lo = code >> 1, code & 1
            hold = hi & (1 - lo)
            new_hi = hold | ((1 - hi) & lo & a)
            new_lo = hold | ((1 - hi) & (1 - a))
            self.assertEqual((new_hi << 1) | new_lo, table[code][a], (code, a))
            self.assertEqual(hi ^ lo, table[code][2], code)

    def test_detector(self):
        """Set 4, figures 8 and 9. Replay the plotted states, then check minimality."""
        state = 0
        observed = [state]
        for bit in (0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1):
            state = DETECTOR[state][1 + bit]
            observed.append(state)
        self.assertEqual(observed, [0, 0, 1, 1, 2, 2, 2, 3, 4, 5, 4, 5])
        self.assertEqual(equivalent_states(DETECTOR), {(s,) for s in range(6)})

    def test_reported_reduction(self):
        """Check the team's seven-to-five reduction against all 14 transitions."""
        mapping = {0: 0, 1: 1, 2: 2, 3: 3, 4: 3, 6: 6, 7: 6}
        for state, (z, zero, one) in ORIGINAL.items():
            expected = (z, mapping[zero], mapping[one])
            self.assertEqual(REPORTED[mapping[state]], expected, state)

    def test_minimal_reduction(self):
        """Recompute the minimum and check the new four-state machine independently."""
        blocks = equivalent_states(ORIGINAL)
        self.assertEqual(blocks, {(0,), (1, 6, 7), (2,), (3, 4)})
        self.assertEqual(equivalent_states(REPORTED), {(0,), (1, 6), (2,), (3,)})
        representative = {s: min(block) for block in blocks for s in block}
        for state, (z, zero, one) in ORIGINAL.items():
            expected = (z, representative[zero], representative[one])
            self.assertEqual(MINIMAL[representative[state]], expected, state)
        self.assertEqual(equivalent_states(MINIMAL), {(s,) for s in MINIMAL})


if __name__ == "__main__":
    unittest.main(verbosity=2)
