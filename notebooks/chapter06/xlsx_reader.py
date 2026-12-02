import zipfile, re
import xml.etree.ElementTree as ET
NS = '{http://schemas.openxmlformats.org/spreadsheetml/2006/main}'
RNS = '{http://schemas.openxmlformats.org/officeDocument/2006/relationships}'
def sheets(path):
    z = zipfile.ZipFile(path)
    ss = []
    if 'xl/sharedStrings.xml' in z.namelist():
        for si in ET.fromstring(z.read('xl/sharedStrings.xml')).iter(NS + 'si'):
            ss.append(''.join(t.text or '' for t in si.iter(NS + 't')))
    wb = ET.fromstring(z.read('xl/workbook.xml'))
    rels = ET.fromstring(z.read('xl/_rels/workbook.xml.rels'))
    rmap = {r.get('Id'): r.get('Target') for r in rels}
    out = {}
    for sh in wb.iter(NS + 'sheet'):
        tgt = rmap[sh.get(RNS + 'id')]
        tgt = tgt.lstrip('/')
        if not tgt.startswith('xl/'): tgt = 'xl/' + tgt
        root = ET.fromstring(z.read(tgt))
        rows = []
        for r in root.iter(NS + 'row'):
            d = {}
            for c in r.findall(NS + 'c'):
                col = re.match(r'[A-Z]+', c.get('r')).group(0)
                v = c.find(NS + 'v')
                if v is None:
                    is_ = c.find(NS + 'is')
                    d[col] = ''.join(t.text or '' for t in is_.iter(NS + 't')) if is_ is not None else None
                else:
                    d[col] = ss[int(v.text)] if c.get('t') == 's' else v.text
            rows.append(d)
        out[sh.get('name')] = rows
    return out
