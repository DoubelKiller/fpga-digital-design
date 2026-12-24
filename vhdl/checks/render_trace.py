"""Render the 12 sampled LED pairs printed by netlist_tb.sv. No dependencies."""
from pathlib import Path
import re
import sys
from xml.sax.saxutils import escape

def draw(rows):
    if [n for n, _, _ in rows] != list(range(1,13)):
        raise ValueError("Expected 12 consecutive TRACE samples")
    out = ['<svg xmlns="http://www.w3.org/2000/svg" width="1110" height="334" viewBox="0 0 1110 334" role="img">',
           '<title>Six outputs over twelve rising edges of the controller clock</title>',
           '<desc>Left lamps sweep, right lamps hold for braking, then both sides flash together. Yellow indicates a high output.</desc>',
           '<rect width="1110" height="334" rx="18" fill="#102a40"/>']

    def label(x,y,t,size,colour,mono=False,strong=False):
        face = 'ui-monospace, monospace' if mono else 'Arial, sans-serif'
        weight = 700 if strong else 400
        out.append(f'<text x="{x}" y="{y}" text-anchor="middle" font-family="{face}" font-weight="{weight}" font-size="{size}" fill="{colour}">{escape(t)}</text>')

    for group,title in enumerate(('Left turn','Left turn + brake','Hazard')):
        x=group*370
        if group:
            out.append(f'<path d="M {x} 28 v 276" stroke="#38556b" stroke-width="1.5"/>')
        label(x+185,47,title,24,'#f8fcff',strong=True)
        for i,col in enumerate(('L2','L1','L0','R0','R1','R2')):
            label(x+90+40*i+22*(i>=3),86,col,16,'#82e8d5',mono=True)
        for j,(n,left,right) in enumerate(rows[group*4:group*4+4]):
            cy=124+51*j
            label(x+38,cy+6,f'{n:02d}',17,'#b4ccdb',mono=True)
            for i,bit in enumerate(left+right[::-1]):
                cx=x+90+40*i+22*(i>=3)
                colour='#ffbf5b' if bit=='1' else '#294960'
                edge='#ffda91' if bit=='1' else '#41617a'
                out.append(f'<rect x="{cx-16}" y="{cy-13}" width="32" height="26" rx="5" fill="{colour}" stroke="{edge}" stroke-width="1.4"/>')
    out.append('</svg>')
    return '\n'.join(out)+'\n'

if __name__ == '__main__':
    data=Path(sys.argv[1]).read_text()
    rows=[(int(n),l,r) for n,l,r in re.findall(r'^TRACE (\d+) ([01]{3}) ([01]{3})$',data,re.M)]
    Path(sys.argv[2]).write_text(draw(rows),encoding='utf-8')
