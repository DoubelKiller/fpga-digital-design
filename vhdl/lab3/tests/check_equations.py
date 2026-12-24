"""Check the two lab FSMs' binary equations without a simulator.

This narrowly scoped checker parses the concurrent and/or/not expressions
before the first register process. It does not interpret clocked VHDL.
"""
import ast
import itertools
from pathlib import Path
import re

RTL = Path(__file__).resolve().parents[1] / "rtl"


def extract(source):
    text = re.sub(r"--[^\n]*", "", source.read_text()).lower()
    logic = re.split(r"\bprocess\b", text, maxsplit=1)[0].split("begin", 1)[1]
    result = {}
    for name, expr in re.findall(r"(\w+)\s*<=\s*([^;]+);", logic):
        result[name] = ast.parse(" ".join(expr.split()), mode="eval").body
    return result


def value(node, wires):
    if isinstance(node, ast.Name):
        return wires[node.id]
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not):
        return not value(node.operand, wires)
    if isinstance(node, ast.BoolOp) and isinstance(node.op, (ast.And, ast.Or)):
        combine = all if isinstance(node.op, ast.And) else any
        return combine(value(child, wires) for child in node.values)
    raise ValueError(f"Unknown expression: {ast.dump(node)}")


def number(bits, equations, wires):
    result = 0
    for bit in bits.split():
        result = 2 * result + int(value(equations[bit], wires))
    return result


def check_blink():
    eq = extract(RTL / "blink_fsm.vhd")
    # Figure 1. Columns are HT = 00, 01, 10, 11 respectively.
    table = ((0, 1, 3, 3), (2, 2, 3, 3), (3, 3, 3, 3), (0, 0, 0, 0))
    count = 0
    for phase, h, t in itertools.product(range(4), range(2), range(2)):
        wires = dict(y1=phase >> 1, y0=phase & 1, h=h, t=t)
        lamps = number("z2 z1 z0", eq, wires)
        actual = number("y1_next y0_next", eq, wires)
        if lamps != 2**phase - 1 or actual != table[phase][2 * h + t]:
            raise AssertionError((wires, lamps, actual))
        count += 1
    return count


def expected(phase, opposite, turn, brake, hazard):
    """Behavioural reference for one side of the six-lamp controller."""
    if hazard:
        return 0 if phase == opposite == 3 else 3
    if brake and not turn:
        return 3
    if phase == 3:
        return 0
    if phase in (1, 2):
        return phase + 1
    if turn and (brake or opposite in (0, 3)):
        return 1
    return 0


def check_pair():
    eq = extract(RTL / "thunderbird.vhd")
    # Start with both sides off. Follow all allowed requests until no new
    # state appears. Figure 5 assumes left and right are mutually exclusive.
    pending = {(0, 0)}
    seen = set()
    count = 0
    while pending:
        left, right = pending.pop()
        seen.add((left, right))
        for b, h, direction in itertools.product(range(2), range(2), range(3)):
            l_req, r_req = direction == 1, direction == 2
            wires = dict(lt1=left >> 1, lt0=left & 1, rt1=right >> 1,
                         rt0=right & 1, l=l_req, r=r_req, h=h, b=b)
            lamps = (number("l2 l1 l0", eq, wires), number("r2 r1 r0", eq, wires))
            pair = (number("lt1_next lt0_next", eq, wires),
                    number("rt1_next rt0_next", eq, wires))
            target = (expected(left, right, l_req, b, h),
                      expected(right, left, r_req, b, h))
            if lamps != (2**left - 1, 2**right - 1) or pair != target:
                raise AssertionError((wires, lamps, pair, target))
            if pair not in seen:
                pending.add(pair)
            count += 1
    if len(seen) != 12:
        raise AssertionError(f"Unexpected reachable set: {sorted(seen)}")
    return len(seen), count


if __name__ == "__main__":
    print(f"Blink_FSM: {check_blink()} binary state/input checks passed")
    states, total = check_pair()
    print(f"Thunderbird: {states} reachable states, {total} binary state/input checks passed")
