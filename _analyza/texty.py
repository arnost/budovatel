#!/usr/bin/env python3
"""Vytáhne z _pisne/ hlavní (český, příp. slovenský) text každé písně bez originálů a poznámek.
Použití: python3 _analyza/texty.py [výstup.jsonl]  – řádek {id, title, obdobi, zeme, text} (vstup pro anotaci
podle ZADANI.md), s volbou --vse i s ostatními poli front matter (motivy, mluvci, …)."""
import glob, json, os, re, sys
import yaml

KOREN = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
JAZYK = re.compile(r'^\*{0,2}[A-ZÁČĎÉĚÍŇÓŘŠŤÚŮÝŽ][a-záčďéěíňóřšťúůýž]+(sky|cky|ště)( originál)?:\*{0,2}\s*$')


def pisne(vse=False):
    for f in sorted(glob.glob(os.path.join(KOREN, '_pisne', '*'))):
        t = open(f, encoding='utf-8').read()
        _, fm, telo = t.split('---', 2)
        fm = yaml.safe_load(fm)
        radky = []
        for r in telo.splitlines():
            if JAZYK.match(r.strip()):
                break
            s = r.strip()
            if s.startswith('{%') or s.startswith('<') or (s.startswith('*') and s.endswith('*') and len(s) > 40):
                continue
            radky.append(s)
        text = re.sub(r'\n{3,}', '\n\n', '\n'.join(radky)).strip()
        p = dict(fm) if vse else {'title': fm.get('title'), 'obdobi': fm.get('obdobi'), 'zeme': fm.get('zeme')}
        yield dict(p, id=os.path.basename(f).rsplit('.', 1)[0], text=text)


if __name__ == '__main__':
    args = [a for a in sys.argv[1:] if a != '--vse']
    out = open(args[0], 'w', encoding='utf-8') if args else sys.stdout
    for p in pisne('--vse' in sys.argv):
        out.write(json.dumps(p, ensure_ascii=False, default=str) + '\n')
