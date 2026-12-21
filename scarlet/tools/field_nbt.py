"""field_nbt: a minimal NBT writer / reader (gzip structure templates) for tools/build_field.py. stdlib only.

Values: int -> TAG_Int, str -> TAG_String, dict -> TAG_Compound, list of ints tagged with Ints(...) -> a TAG_List of
TAG_Int (structure positions / sizes are lists of ints), other lists -> TAG_List of the element type. Output is byte-stable
(compound keys in insertion order, gzip mtime 0)."""
import gzip
import io
import struct


class Ints(list):
    """a TAG_List of TAG_Int"""


def _w_str(b, s):
    e = s.encode('utf-8')
    b.write(struct.pack('>H', len(e)))
    b.write(e)


def _tag(v):
    if isinstance(v, bool):
        return 1
    if isinstance(v, int):
        return 3
    if isinstance(v, str):
        return 8
    if isinstance(v, dict):
        return 10
    if isinstance(v, list):
        return 9
    raise TypeError(type(v))


def _w(b, v):
    t = _tag(v)
    if t == 1:
        b.write(struct.pack('>b', 1 if v else 0))
    elif t == 3:
        b.write(struct.pack('>i', v))
    elif t == 8:
        _w_str(b, v)
    elif t == 10:
        for k, x in v.items():
            b.write(bytes([_tag(x)]))
            _w_str(b, k)
            _w(b, x)
        b.write(b'\x00')
    elif t == 9:
        if isinstance(v, Ints):
            b.write(b'\x03')
            b.write(struct.pack('>i', len(v)))
            b.write(struct.pack('>%di' % len(v), *v))
        elif not v:
            b.write(b'\x00')
            b.write(struct.pack('>i', 0))
        else:
            et = _tag(v[0])
            b.write(bytes([et]))
            b.write(struct.pack('>i', len(v)))
            for x in v:
                _w(b, x)


def dumps(root):
    """gzip bytes of an unnamed root compound (byte-stable)"""
    b = io.BytesIO()
    b.write(b'\x0a')
    _w_str(b, '')
    _w(b, root)
    raw = b.getvalue()
    out = io.BytesIO()
    with gzip.GzipFile(fileobj=out, mode='wb', compresslevel=9, mtime=0, filename='') as f:
        f.write(raw)
    return out.getvalue()


def _r(f, t):
    if t == 1:
        return struct.unpack('>b', f.read(1))[0]
    if t == 2:
        return struct.unpack('>h', f.read(2))[0]
    if t == 3:
        return struct.unpack('>i', f.read(4))[0]
    if t == 4:
        return struct.unpack('>q', f.read(8))[0]
    if t == 5:
        return struct.unpack('>f', f.read(4))[0]
    if t == 6:
        return struct.unpack('>d', f.read(8))[0]
    if t == 8:
        n = struct.unpack('>H', f.read(2))[0]
        return f.read(n).decode('utf-8')
    if t == 9:
        et = f.read(1)[0]
        n = struct.unpack('>i', f.read(4))[0]
        return [_r(f, et) for _ in range(n)]
    if t == 10:
        d = {}
        while True:
            tt = f.read(1)[0]
            if tt == 0:
                return d
            n = struct.unpack('>H', f.read(2))[0]
            k = f.read(n).decode('utf-8')
            d[k] = _r(f, tt)
    if t == 11:
        n = struct.unpack('>i', f.read(4))[0]
        return list(struct.unpack('>%di' % n, f.read(4 * n)))
    raise ValueError(t)


def loads(data):
    f = io.BytesIO(gzip.decompress(data))
    t = f.read(1)[0]
    n = struct.unpack('>H', f.read(2))[0]
    f.read(n)
    return _r(f, t)


def state_parts(b):
    """'minecraft:x[a=b,c=d]' -> ('minecraft:x', {'a': 'b', 'c': 'd'})"""
    if '[' not in b:
        return b, {}
    name, props = b[:-1].split('[', 1)
    return name, dict(kv.split('=', 1) for kv in props.split(',') if kv)


def template(blocks, size, data_version):
    """structure template compound of {(dx, dy, dz): block state} (relative positions), byte-stable order"""
    pal = []
    idx = {}
    items = []
    for (x, y, z), b in sorted(blocks.items(), key=lambda kv: (kv[0][1], kv[0][2], kv[0][0])):
        if b not in idx:
            idx[b] = len(pal)
            name, props = state_parts(b)
            e = {'id': name}                     # 26.3 block state codec: 'id' + 'properties' (as vanilla's own templates)
            if props:
                e['properties'] = dict(sorted(props.items()))
            pal.append(e)
        items.append({'pos': Ints([x, y, z]), 'state': idx[b]})
    return {'DataVersion': data_version, 'size': Ints(list(size)), 'palette': pal, 'blocks': items, 'entities': []}
