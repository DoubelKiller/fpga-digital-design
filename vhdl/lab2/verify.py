"""Cross-check the binary logic in this lab against independent specifications.

This deliberately small reader supports only the equations and named port
maps used here. GHDL handles VHDL semantics, timing and signal resolution.
"""
import ast
import itertools
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent


def read_rtl(name):
    text = (HERE / 'rtl' / (name + '.vhd')).read_text(encoding='utf-8')
    return ' '.join(re.sub(r'--[^\n]*', '', text).lower().split())


def equation(name, output):
    """Read one Boolean assignment. Parenthesised XOR pairs use Python's ^."""
    text = re.search(rf'\b{output}\s*<=\s*(.*?);', read_rtl(name))[1]
    text = re.sub(r'number\((\d)\)', r'bit\1', text).replace(' xor ', ' ^ ')
    return ast.parse(text, mode='eval').body


def logic(node, values):
    if isinstance(node, ast.Name):
        return values[node.id]
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.Not):
        return int(not logic(node.operand, values))
    if isinstance(node, ast.BoolOp) and isinstance(node.op, (ast.And, ast.Or)):
        op = all if isinstance(node.op, ast.And) else any
        return int(op(logic(item, values) for item in node.values))
    if isinstance(node, ast.BinOp) and isinstance(node.op, ast.BitXor):
        return logic(node.left, values) ^ logic(node.right, values)
    raise ValueError(f'Unsupported Boolean expression: {ast.dump(node)}')


def port_maps(name, count):
    text = read_rtl(name)
    stages = []
    for group in re.findall(r'\bport map\s*\((.*?)\)\s*;', text):
        ports = dict(pair.split('=>') for pair in group.replace(' ', '').split(','))
        if set(ports) != set('abcst'):
            raise ValueError(f'Unexpected full-adder ports in {name}')
        stages.append(ports)
    if len(stages) != count:
        raise ValueError(f'Expected {count} stages in {name}')
    return stages


def check(equal, description):
    if not equal:
        raise AssertionError(description)


def check_primes():
    original = equation('prime', 'isprime')
    revised = equation('prime_corrected', 'isprime')
    # Assignment 1, equation (6), rows 0 through 15.
    table = (0, 1, 1, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0, 1, 0, 0)
    differences = []
    for n, submitted in enumerate(table):
        bits = {f'bit{i}': (n >> i) & 1 for i in range(4)}
        expected = n >= 2 and all(n % d for d in range(2, n))
        actual = logic(original, bits)
        check(actual == submitted, f'Submitted truth table differs at {n}')
        if actual != expected:
            differences.append(n)
        check(logic(revised, bits) == expected, f'Revised prime detector differs at {n}')
    check(differences == [1], f'Unexpected differences at {differences}')
    print('Prime detector | report 16/16 | standard 15/16 (input 1) | revised 16/16')


def check_adders():
    outputs = {key: equation('full_adder', key) for key in ('s', 't')}

    def apply(ports, nets):
        inputs = {key: nets[ports[key]] for key in 'abc'}
        for key, expr in outputs.items():
            nets[ports[key]] = logic(expr, inputs)

    adapter = port_maps('full_adder_basys3', 1)[0]
    for bits in itertools.product(range(2), repeat=3):
        nets = dict(zip('xyz', bits))
        apply(adapter, nets)
        check(2 * nets['c'] + nets['s'] == sum(bits), f'Full adder differs at {bits}')
    print('Full adder and board adapter | 8/8')

    stages = port_maps('adder', 4)
    carries = 0
    for x, y in itertools.product(range(16), repeat=2):
        nets = {"'0'": 0}
        for i in range(4):
            nets[f'x({i})'] = (x >> i) & 1
            nets[f'y({i})'] = (y >> i) & 1
        for stage in stages:
            apply(stage, nets)
        result = sum(nets[f's({i})'] << i for i in range(5))
        check(result == x + y, f'Four-bit adder returned {result} for {x} + {y}')
        carries += nets['s(4)']
    check(carries == 120, 'Incorrect number of carry-outs')
    print(f'Four-bit ripple-carry adder | 256/256 | {carries} with carry-out')


if __name__ == '__main__':
    check_primes()
    check_adders()
