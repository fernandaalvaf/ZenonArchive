"""Unified opening and closing formula tables of the letters for chapter 6 (Tables 26 and 34 of the book).

One extraction, one unit (the text), one corpus N = 829. Text types are read from the database table DocumentsT;
TM 1136 (petition/letter) counts as a letter AND as a petition.

Run after letters.ipynb:  python3 -I build_unified_letters.py
Inputs (none modified):
  database/csv/DocumentsT.csv  text types (Content) and papyri.info URL, N = 829
  data/chapter06/hand_annotation/manual_letters-greetings-corrected_2023-08-12.xlsx    hand-corrected greetings (Sheet1, 459 rows)
  outputs/chapter06/letters_and_formulas_2023/  written by letters.ipynb:
    letters_zenon_greetings_2023-08-12.csv      raw greetings (475 rows)
    duke-nlp_closings-all_2023-08-12.csv        closings (Duke NLP, all texts)
    duke-nlp_greetings-all_2023-08-12.csv       greetings of all Duke NLP texts (comparison)
Outputs: CSV files in outputs/chapter06/letters_unified/ (or under THESIS_OUT, if set).
"""
import os, sys, csv, re, collections as C
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..'))   # CHANGED: repository root
OUTROOT = os.environ.get('THESIS_OUT', os.path.join(ROOT, 'outputs'))   # CHANGED
sys.path.insert(0, HERE)
import xlsx_reader as xl

DATE = '2026-10-29'
P = os.path.join(OUTROOT, 'chapter06/letters_and_formulas_2023/')   # CHANGED: written by letters.ipynb
OUTDIR = os.path.join(OUTROOT, 'chapter06/letters_unified')   # CHANGED
os.makedirs(OUTDIR, exist_ok=True)
rd = lambda p: list(csv.DictReader(open(p, encoding='utf-8-sig')))
NONE = 'none detected'
NOMDAT = 'NOM DAT χαίρειν'
norm = lambda s: re.sub(r'\s+', ' ', (s or '').strip())

# ---- 1. corpus and text types (current database, read-only)
# CHANGED: read the published table database/csv/DocumentsT.csv instead of zenon.sqlite
_docs = rd(os.path.join(ROOT, 'database/csv/DocumentsT.csv'))
content = {r['TMID']: r['Content'] for r in _docs}
url = {r['TMID']: (r['Papyriinfo'] or '') for r in _docs}

ROMAN = {'1': 'I', '2': 'II', '3': 'III', '4': 'IV', '5': 'V', '6': 'VI', '7': 'VII', '8': 'VIII', '9': 'IX', '10': 'X'}
COLL = {'p.cair.zen': 'P. Cairo Zen.', 'p.mich': 'P. Mich.'}


def pub(t):
    """Publication in house format, derived from the papyri.info URL (…/ddbdp/<collection>;<volume>;<number>); '' if not derivable."""
    m = re.search(r'/ddbdp/([a-z.]+);(\d+);(\w+)', url.get(t, ''))
    if not m or m.group(1) not in COLL:
        return ''
    return '%s %s %s' % (COLL[m.group(1)], ROMAN.get(m.group(2), m.group(2)), re.sub(r'v$', ' (verso)', m.group(3)))

N = len(content)
ttype = {t: c.split(':')[0].strip().lower() for t, c in content.items()}

# ---- 2. greetings: raw vs hand-corrected
raw = rd(P + 'letters_zenon_greetings_2023-08-12.csv')
fin_rows = xl.sheets(os.path.join(ROOT, 'data/chapter06/hand_annotation/manual_letters-greetings-corrected_2023-08-12.xlsx'))['Sheet1'][1:]
fin = [dict(TMID=r['A'], Phrase=r.get('B'), Pos=r.get('C'), Formula=norm(r.get('D')), Content=r.get('E')) for r in fin_rows]
raw_k = C.Counter((r['TMID'], norm(r['Opening Formula'])) for r in raw)
fin_k = C.Counter((r['TMID'], r['Formula']) for r in fin)
fin_ids, raw_ids = {r['TMID'] for r in fin}, {r['TMID'] for r in raw}

# corrections log (raw -> corrected), per text
log = []
for t in sorted(raw_ids | fin_ids, key=int):
    a = sorted(f for (x, f), n in raw_k.items() if x == t for _ in range(n))
    b = sorted(f for (x, f), n in fin_k.items() if x == t for _ in range(n))
    if a != b:
        action = 'dropped (no greeting kept)' if not b else ('added' if not a else 'relabelled/changed')
        log.append([t, content.get(t, '?'), ' | '.join(a), ' | '.join(b), action])

# ---- 3. per-text opening formula = FIRST greeting by position (corrected data)
by_t = C.defaultdict(list)
for r in fin:
    try: pos = float(r['Pos'])
    except Exception: pos = 0.0
    by_t[r['TMID']].append((pos, r['Formula']))
opening, n_greet, other_open = {}, {}, {}
for t in content:
    g = sorted(by_t.get(t, []))
    opening[t] = g[0][1] if g else NONE
    n_greet[t] = len(g)
    other_open[t] = ' | '.join(f for _, f in g[1:]) if len(g) > 1 else ''

# ---- 4. per-text closing = FIRST closing in file order
clos = C.defaultdict(list)
for r in rd(P + 'duke-nlp_closings-all_2023-08-12.csv'):
    clos[r['TMID']].append(r['Closing type'])
closing, n_clos, clos_var = {}, {}, {}
for t in content:
    c = clos.get(t, [])
    closing[t] = c[0] if c else NONE
    n_clos[t] = len(c)
    clos_var[t] = ' | '.join(c) if len(set(c)) > 1 else ''

# ---- 5. typology conflicts (chapter text vs database label)
CONFLICT = {'1136': 'petition/letter: counts as a petition AND as a letter (author decision 2026-10-29)'}

# ---- 6. outputs
def out(name, header, data):
    path = os.path.join(OUTDIR, '%s_%s.csv' % (name, DATE))   # CHANGED: outputs/, not the script folder
    with open(path, 'w', encoding='utf-8', newline='') as f:
        w = csv.writer(f); w.writerow(header); w.writerows(data)
    return path

texts = []
for t in sorted(content, key=int):
    texts.append([t, pub(t), content[t], ttype[t], opening[t], n_greet[t], other_open[t], closing[t], n_clos[t], clos_var[t],
                  'yes' if t in {x[0] for x in log} else '', CONFLICT.get(t, '')])
out('unified_texts', ['TMID', 'Publication', 'Content (database)', 'Type', 'Opening formula (first greeting, corrected)', 'n greetings', 'other greetings',
                      'Closing (first closing)', 'n closings', 'closing variants (if types differ)', 'hand-corrected', 'typology conflict'], texts)
out('multi_unit_texts', ['TMID', 'Publication', 'Type', 'n greetings', 'greetings (all, in order)', 'n closings', 'closing types (all)'],
    [[t, pub(t), ttype[t], n_greet[t], (opening[t] + (' | ' + other_open[t] if other_open[t] else '')) if n_greet[t] else '', n_clos[t], ' | '.join(clos[t])]
     for t in sorted(content, key=int) if n_greet[t] > 1 or n_clos[t] > 1])
out('hand_corrections_log', ['TMID', 'Content', 'raw extraction', 'after hand correction', 'action'], log)

types = [k for k, _ in C.Counter(ttype.values()).most_common()]
t1 = []
for ty in types:
    ids = [t for t in content if ttype[t] == ty]
    cnt = C.Counter(opening[t] for t in ids)
    t1.append([ty, 'TOTAL', len(ids)])
    for f, n in sorted(cnt.items(), key=lambda x: (x[0] == NONE, -x[1], x[0])):
        t1.append([ty, f, n])
out('table1_openings_by_type', ['Type of text', 'Opening formula (or TOTAL)', 'Texts'], t1)

DUAL = {t for t in content if content[t] == 'petition/letter'}      # counts in both groups
letters = [t for t in content if ttype[t] == 'letter' or t in DUAL]
petitions = [t for t in content if ttype[t] == 'petition' or t in DUAL]
t4 = C.Counter((opening[t], closing[t]) for t in letters)
t4rows = [[o, c, n] for (o, c), n in sorted(t4.items(), key=lambda x: (x[0][0] == NONE, x[0][0], x[0][1] == NONE, -x[1]))]
t4rows.append(['TOTAL', '', len(letters)])
out('table4_letters_opening_by_closing', ['Opening formula', 'Closing formula', 'Letters'], t4rows)

# ---- 7. shares (letters)
nd = sum(opening[t] == NOMDAT for t in letters)
det = sum(opening[t] != NONE for t in letters)
# comparison: all Duke NLP texts of genre 'letter', first greeting per text (same rule)
dg = rd(P + 'duke-nlp_greetings-all_2023-08-12.csv')
dt = C.defaultdict(list)
for r in dg:
    if 'letter' in r['Genre'].lower():
        try: pos = float(r['Phrase position'])
        except Exception: pos = 0.0
        dt[r['TMID']].append((pos, norm(r['Opening Formula'])))
dnd = sum(sorted(v)[0][1] == NOMDAT for v in dt.values())
shares = [
    ['Zenon letters (text type letter + the petition/letter text TM 1136)', len(letters)],
    ['Zenon petitions (text type petition + TM 1136)', len(petitions)],
    ['  with a detected opening formula', det],
    ['  with NOM. DAT. χαίρειν as first greeting', nd],
    ['  share of ALL Zenon letters (%)', round(100 * nd / len(letters), 1)],
    ['  share of Zenon letters WITH a detected opening (%)', round(100 * nd / det, 1)],
    ['Duke NLP texts of genre letter (all papyri), one per text, with a detected greeting', len(dt)],
    ['  with NOM. DAT. χαίρειν as first greeting', dnd],
    ['  share (%)', round(100 * dnd / len(dt), 1)],
]
out('shares', ['Measure', 'Value'], shares)

# ---- 8. console summary
print('corpus N =', N, '| types:', dict(C.Counter(ttype.values())))
print('petitions:', len(petitions), '| letters:', len(letters), '| opening detected:', det, '| NOM DAT:', nd)
print('multi-unit texts:', sum(1 for t in content if n_greet[t] > 1 or n_clos[t] > 1),
      '(multiple greetings:', sum(n_greet[t] > 1 for t in content), '| multiple closings:', sum(n_clos[t] > 1 for t in content), ')')
print('hand corrections logged for', len(log), 'texts')
for r in shares: print('  ', r)
