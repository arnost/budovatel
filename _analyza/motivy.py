#!/usr/bin/env python3
"""Souhrny motivů a narativu z _analyza/anotace.jsonl (anotace podle _analyza/ZADANI.md) a _pisne/.
Použití: python3 _analyza/motivy.py  – vypíše tabulky (markdown) pro stať o motivech."""
import collections as C, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from texty import pisne

D = os.path.dirname(os.path.abspath(__file__))
A = {a['id']: a for a in map(json.loads, open(os.path.join(D, 'anotace.jsonl'), encoding='utf-8'))}
P = {p['id']: dict(p, **A[p['id']]) for p in pisne() if p['id'] in A}
NEPRATELE = {'Hitler', 'Truman', 'Wrangel', 'Kolčak', 'Machno', 'Děnikin', 'Tusar', 'Eisenhower', 'MacArthur', 'Čankajšek', 'Franco', 'Mussolini', 'Churchill', 'Dulles', 'Adenauer', 'Tito', 'Rhee', 'Syngman'}

def skupiny():
    bud = [p for p in P.values() if p['obdobi'] == 'budovatelske']
    yield 'všechny písně', list(P.values())
    yield 'starší (do 1918)', [p for p in P.values() if p['obdobi'] in ('nejstarsi', 'selske', 'obrozeni', 'delnicke')]
    yield 'meziválečné a válečné', [p for p in P.values() if p['obdobi'] == 'mezivalecne']
    yield 'budovatelské české a slovenské', [p for p in bud if p['zeme'] in ('cesko', 'slovensko')]
    yield 'budovatelské sovětské', [p for p in bud if p['zeme'] == 'sssr']
    yield 'budovatelské lidových demokracií', [p for p in bud if p['zeme'] not in ('cesko', 'slovensko', 'sssr')]

def pct(n, z): return f'{100 * n / z:.0f} %' if z else '–'

def tabulka(nazev, klic, hodnoty):
    sk = list(skupiny())
    print(f'\n### {nazev}\n\n| | ' + ' | '.join(f'{s} ({len(l)})' for s, l in sk) + ' |\n' + '|---' * (len(sk) + 1) + '|')
    for h in hodnoty:
        print(f'| {h} | ' + ' | '.join(pct(sum(klic(p, h) for p in l), len(l)) for _, l in sk) + ' |')

MOTIVY = ['prace', 'prumysl', 'vesnice', 'armada', 'boj', 'mir', 'vudce', 'strana', 'sssr', 'solidarita', 'mladez', 'deti',
          'revoluce', 'vlast', 'priroda', 'laska', 'zena', 'svatek', 'budoucnost', 'bida', 'obet', 'radost', 'nepritel']
tabulka('Motivy (podíl písní, ve kterých motiv zazní)', lambda p, h: h in p['motivy'], MOTIVY)
tabulka('Hlavní motiv', lambda p, h: p['hlavni'] == h, MOTIVY)
tabulka('Mluvčí', lambda p, h: p['mluvci'] == h, ['my', 'ja', 'vypravec', 'dialog', 'smiseny'])
tabulka('Výzva v rozkazovacím způsobu', lambda p, h: p['vyzva'], ['ano'])
tabulka('Časové roviny', lambda p, h: set(h.split('+')) <= set(p['cas']), ['minulost', 'pritomnost', 'budoucnost', 'minulost+budoucnost'])
tabulka('Nepřítel', lambda p, h: h in p['nepritel'], sorted({n for p in P.values() for n in p['nepritel']}))
v = C.Counter(j for p in P.values() for j in set(p['vudci']) if j not in NEPRATELE)
print('\n### Jmenovaní vůdci a vzory\n\n' + ', '.join(f'{j} {n}' for j, n in v.most_common(30)))
