#!/usr/bin/env python3
"""Cornerstone: builds the client patch from client/rows.json, the files of the patch, and a set of client tables.

  build_client.py --base DBC --files DIR --out patch-X.MPQ --storm libstorm.so [--over DBC2]

  --base   folder with the tables (*.dbc) of an unchanged 3.3.5a client (12340), highest patch first
  --files  folder with the other files of the patch, as client/files.json lists them (unpack the released patch-X.MPQ)
  --over   folder with the tables of another patch that must stay in force, for example Individual Progression's patch S or V.
           Its tables are used instead of the base where the core has rows in the same table
  --storm  StormLib, which writes the archive; without --out the tables are only written into --tables DIR

The script never changes its inputs. Every file is read back out of the finished archive and compared."""
import argparse, ctypes, hashlib, json, os, shutil, struct, tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent.parent
STR = {'GameObjectDisplayInfo': [1], 'CreatureModelData': [2], 'CreatureDisplayInfo': [6, 7, 8, 9], 'CreatureDisplayInfoExtra': [20],
       'Spell': [c for a in (136, 153, 170, 187) for c in range(a, a + 16)], 'WorldStateUI': [],
       'Item': [], 'SkillLineAbility': [], 'SkillRaceClassInfo': [], 'TransportAnimation': [], 'Light': [], 'CharStartOutfit': []}
class Table:
    def __init__(self, name, raw):
        self.name = name; assert raw[:4] == b'WDBC', name
        self.n, self.fc, self.rs, self.ss = struct.unpack_from('<4I', raw, 4); at = 20 + self.n * self.rs
        assert len(raw) == at + self.ss, name; self.text = raw[at:]; self.rows = [raw[20 + i * self.rs: 20 + (i + 1) * self.rs] for i in range(self.n)]
    def id(self, r): return struct.unpack_from('<I', r)[0]
    def ids(self): return {self.id(r): r for r in self.rows}
    def plain(self, r):
        """The row as numbers, with its texts written out."""
        v = list(struct.unpack('<%dI' % (self.rs // 4), r))
        for c in STR[self.name]: v[c] = self.text[v[c]:self.text.index(b'\0', v[c])].decode('utf8')
        return v
    def add(self, rows, replace=False):
        """Rows from plain(); a number that exists is refused unless replace is set."""
        have = {self.id(r): i for i, r in enumerate(self.rows)}; text = bytearray(self.text); known = {}
        for v in rows:
            v = list(v)
            for c in STR[self.name]:
                b = v[c].encode() + b'\0'
                if b == b'\0': v[c] = 0; continue
                if b not in known: known[b] = len(text); text += b
                v[c] = known[b]
            raw = struct.pack('<%dI' % len(v), *v); assert len(raw) == self.rs, self.name
            if v[0] in have:
                assert replace, f'{self.name} {v[0]} exists'; self.rows[have[v[0]]] = raw
            else: have[v[0]] = len(self.rows); self.rows.append(raw)
        self.text = bytes(text); return self
    def bytes(self): return b'WDBC' + struct.pack('<4I', len(self.rows), self.fc, self.rs, len(self.text)) + b''.join(self.rows) + self.text
OURS = {'SkillLineAbility': [21983], 'CharStartOutfit': range(368, 376), 'SkillRaceClassInfo': range(971, 1030), 'GameObjectDisplayInfo': [9702, 9704]}     # numbers of older versions, taken out if the base still has them
def tables(rows, base):
    """base(name) -> the table to build on (Blizzard's, or Individual Progression's); ours are taken out first and put in again."""
    files = {}
    for name, want in rows['tables'].items():
        t = base(name); drop = {int(k) for k in want} | set(OURS.get(name, ()))
        if name == 'TransportAnimation':
            entry = lambda q: struct.unpack_from('<I', q, 4)[0]; mine = sorted((v['row'] for v in want.values()), key=lambda v: (v[1], v[2])); who = {v[1] for v in mine}
            t.rows = [q for q in t.rows if entry(q) not in who]; keep = [entry(q) for q in t.rows]; assert keep == sorted(keep) and max(keep) < min(who), 'order of TransportAnimation'
            assert not {t.id(q) for q in t.rows} & {v[0] for v in mine}
        else: t.rows = [q for q in t.rows if t.id(q) not in drop]; mine = [v['row'] for v in want.values()]
        files[name] = t.add(mine).bytes()
    raw = base('CharBaseInfo'); n, fc, rs, ss = struct.unpack_from('<4I', raw, 4); assert (fc, rs) == (2, 2)
    pairs = [raw[20 + 2 * i: 22 + 2 * i] for i in range(n)]; drop = {bytes(p) for p in ((5, 2), (5, 3), (1, 3), (4, 8))}
    pairs = [p for p in pairs if p not in drop]; assert len(pairs) == 62, len(pairs); pairs += [bytes((5, 2))]; pairs.sort()
    files['CharBaseInfo'] = b'WDBC' + struct.pack('<4I', len(pairs), 2, 2, ss) + b''.join(pairs) + raw[20 + n * rs:]
    t = base('WorldStateUI')
    for ch in rows['changed_fields']['WorldStateUI']:
        i = next(i for i, q in enumerate(t.rows) if t.id(q) == ch['row']); v = list(struct.unpack('<63I', t.rows[i])); assert v[ch['field']] in (ch['from'], 2426, ch['to'])
        v[ch['field']] = ch['to']; t.rows[i] = struct.pack('<63I', *v)
    files['WorldStateUI'] = t.bytes()
    return files

def build(base, files, over=None, check=True):
    """{member: bytes} of the whole patch."""
    rows = json.loads((HERE / 'client/rows.json').read_text()); want = json.loads((HERE / 'client/files.json').read_text())
    def table(name):
        p = next(q / (name + '.dbc') for q in ([Path(over)] if over else []) + [Path(base)] if (q / (name + '.dbc')).exists())
        return p.read_bytes() if name == 'CharBaseInfo' else Table(name, p.read_bytes())
    out = {f'DBFilesClient\\{n}.dbc': b for n, b in tables(rows, table).items()}
    have = {}
    for root in files:
        for p in Path(root).rglob('*'):
            if p.is_file(): have.setdefault(str(p.relative_to(root)).replace('/', '\\').lower(), p)
    for name, f in want.items():
        b = have[name.lower()].read_bytes()
        if check: assert hashlib.sha256(b).hexdigest() == f['sha256'], 'not the file of this version: ' + name
        out[name] = b
    return out
def pack(files, out, storm):
    lib = ctypes.CDLL(str(storm)); h = ctypes.c_void_p(); out = Path(out); part = out.with_name(out.name + '.part')
    if part.exists(): part.unlink()
    assert lib.SFileCreateArchive(str(part).encode(), 0x00100000, len(files) + 16, ctypes.byref(h)), 'the archive could not be made'
    tmp = Path(tempfile.mkdtemp())
    try:
        for i, (name, data) in enumerate(sorted(files.items())):
            p = tmp / 'f'; p.write_bytes(data)
            assert lib.SFileAddFileEx(h, str(p).encode(), name.encode(), ctypes.c_uint(0x200 | 0x80000000), ctypes.c_uint(2), ctypes.c_uint(0xFFFFFFFF)), name
        assert lib.SFileCloseArchive(h); h = ctypes.c_void_p()
        assert lib.SFileOpenArchive(str(part).encode(), 0, 0x100, ctypes.byref(h))
        for name, data in files.items():
            f = ctypes.c_void_p(); assert lib.SFileOpenFileEx(h, name.encode(), 0, ctypes.byref(f)), name
            buf = ctypes.create_string_buffer(len(data) + 1); n = ctypes.c_uint()
            lib.SFileReadFile(f, buf, len(data) + 1, ctypes.byref(n), None); assert n.value == len(data) and buf.raw[:n.value] == data, 'read back: ' + name; lib.SFileCloseFile(f)
        lib.SFileCloseArchive(h)
    finally: shutil.rmtree(tmp)
    os.replace(part, out)
if __name__ == '__main__':
    a = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    a.add_argument('--base', required=True); a.add_argument('--files', action='append', default=[]); a.add_argument('--over'); a.add_argument('--out'); a.add_argument('--storm'); a.add_argument('--tables'); a = a.parse_args()
    f = build(a.base, a.files, a.over)
    if a.tables:
        Path(a.tables).mkdir(parents=True, exist_ok=True)
        for n, b in f.items():
            if n.startswith('DBFilesClient'): (Path(a.tables) / n.split('\\')[1]).write_bytes(b)
    if a.out: pack(f, a.out, a.storm); print(a.out, os.path.getsize(a.out), hashlib.sha256(Path(a.out).read_bytes()).hexdigest())
