#!/usr/bin/env python3
"""Plays a short script on a real 26.3 server with a headless client and records every packet the client gets, for replay.py.

usage: RLK_DEV=<dev folder> record.py <pack folder> <out.pkl> [<script file>]        (the server: tools/dev/prof/srv.sh, README there)
The pack is copied with a tracer added (namespace rigdbg: one chat line `TR t=<game time> x= y= z= yaw= <scores of the player>` a tick).
The script starts when the avatar stands at the spawn of a built map (the world of the dev server is kept; built if missing), looking south, the
training dummy gone. One command a line:
  mark <name>          a name for this moment (replay.py --marks)          wait <seconds>
  input <keys>         held from now: f b l r j s p, '-' = none            tap <key> <keys after>   the key for .08 s
  look <yaw>           parry (the swap key)       dodge (the drop key)       click <n> <every s>      left clicks on the click shield
  mob <distance>       a standing husk (100000 HP) in the direction of the look     hit  it hits the avatar (the damage path of a real attack)
  cmd <console command>
"""
import hashlib, os, pickle, re, select, shutil, socket, struct, subprocess, sys, tempfile, threading, time, uuid, json
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from replay import varint

DEV = os.environ['RLK_DEV']; PROF = DEV + '/mcprof'; SRV = str(HERE.parent / 'prof/srv.sh'); AV = '@e[tag=rlk_av,limit=1]'
SCORES = ['pmClip', 'pmTick', 'pmShown', 'pmLoc', 'pmLg', 'pmTrn', 'pmRunT', 'pmBlend', 'pmSheath', 'pmHs', 'pmArcT', 'pmHurtT', 'atkStep', 'atkCD', 'atkBuf', 'comboStep', 'dashCool', 'dashMoveT', 'stepT', 'curHealth']
DEFAULT = """mob 3.6
mark stand
wait .5
mark combo
click 20 .09
wait 1.1
mark run
input l
wait .9
mark dodge
dodge
wait .6
mark turn
input r
wait .7
input -
mark stop
wait .7
mark parry
parry
wait .06
hit
wait 1.2
mark perfect dodge
dodge
wait .06
hit
wait 1.34
mark jump
input fj
wait .1
input f
wait .8
input -
wait .4
mark end
"""


def tracer(pack):
    d = pack / 'data/rigdbg/function'; d.mkdir(parents=True)
    line = [{'text': 'TR'}] + [x for n in ('t', 'x', 'y', 'z', 'yaw') for x in ({'text': f' {n}='}, {'score': {'name': '#' + n, 'objective': 'rd'}})]
    line += [x for o in SCORES for x in ({'text': f' {o}='}, {'score': {'name': 'Bot', 'objective': o}})]
    (d / 'on.mcfunction').write_text('scoreboard objectives add rd dummy\nfunction rigdbg:t\n')
    (d / 't.mcfunction').write_text('\n'.join(['execute store result score #t rd run time query gametime'] +
        [f'execute store result score #{n} rd run data get entity {AV} {p}' for n, p in (('x', 'Pos[0] 1000'), ('y', 'Pos[1] 1000'), ('z', 'Pos[2] 1000'), ('yaw', 'Rotation[0] 10'))] +
        ['tellraw @a ' + json.dumps(line), 'schedule function rigdbg:t 1t']) + '\n')


def console(*lines):
    with open(PROF + '/in.fifo', 'w') as f: f.write(''.join(c + '\n' for c in lines))


def shield(c):
    """the click shield of the avatar (not another interaction entity that came into view)"""
    console('data get entity @e[tag=rlk_avsh,limit=1] UUID'); time.sleep(.12)
    u = re.findall(r'entity data: \[I; ([-\d, ]+)\]', open(PROF + '/run.log', errors='replace').read())
    c.shield = c.boxes.get(struct.pack('>4i', *map(int, u[-1].split(',')))) if u else None


def until(cond, seconds):
    for n in range(int(seconds * 2)):
        console(f'execute if {cond} run say REC_{n}'); time.sleep(.5)
        if f'REC_{n}' in open(PROF + '/run.log', errors='replace').read(): return
    raise SystemExit(f'timeout: {cond}')


def out_varint(n):
    n &= 0xFFFFFFFF; o = b''
    while n > 0x7F: o += bytes([n & 0x7F | 0x80]); n >>= 7
    return o + bytes([n])


class Client(threading.Thread):
    """protocol 777, offline mode, no compression; answers what a client must answer and sends its keys and its look every tick"""
    def __init__(s, port):
        super().__init__(daemon=True); s.port, s.raw, s.queue, s.keys, s.yaw, s.boxes, s.shield, s.pos, s.next, s.state, s.lock = port, [], [], 0, 0., {}, None, [0., 0., 0.], None, 'login', threading.Lock()

    def send(s, i, d=b''):
        b = out_varint(i) + d
        with s.lock: s.sock.sendall(out_varint(len(b)) + b)

    def hold(s, keys): s.keys = sum({'f': 1, 'b': 2, 'l': 4, 'r': 8, 'j': 16, 's': 32, 'p': 64}.get(c, 0) for c in keys)
    def click(s): s.shield is not None and s.queue.append((1, out_varint(s.shield)))
    def swap(s): s.queue.append((41, out_varint(7) + struct.pack('>q', 0) + b'\x00\x00'))
    def drop(s): s.queue.append((41, out_varint(5) + struct.pack('>q', 0) + b'\x00\x00'))

    def run(s):
        text = lambda t: out_varint(len(t)) + t.encode()
        h = bytearray(hashlib.md5(b'OfflinePlayer:Bot').digest()); h[6] = h[6] & 15 | 48; h[8] = h[8] & 63 | 128
        s.sock = socket.create_connection(('127.0.0.1', s.port)); s.sock.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1); buf, sent, n = b'', None, 0
        s.send(0, out_varint(777) + text('127.0.0.1') + struct.pack('>H', s.port) + b'\x02'); s.send(0, text('Bot') + uuid.UUID(bytes=bytes(h)).bytes)
        while True:
            if select.select([s.sock], [], [], .5 if s.next is None else max(0., s.next - time.time()))[0]:
                d = s.sock.recv(1 << 20)
                if not d: return
                buf += d
            while True:
                try: size, p = varint(buf, 0)
                except IndexError: break
                if len(buf) < p + size: break
                b, buf = buf[p:p + size], buf[p + size:]; i, q = varint(b, 0); getattr(s, s.state)(i, b[q:])
            if s.next is None or time.time() < s.next: continue
            s.next = max(s.next + .05, time.time() - 2); n += 1
            if n % 100 == 0: s.send(23, b'\x01\x00')
            while s.queue: s.send(*s.queue.pop(0))
            if s.keys != sent: s.send(43, bytes([s.keys])); sent = s.keys
            s.send(32, struct.pack('>ffB', s.yaw, 0, 1)); s.send(13)

    def login(s, i, d):
        if i == 2: s.send(3); s.state = 'config'; s.send(0, b'\x05en_us\x0a\x00\x01\x7f\x01\x00\x01\x00')

    def config(s, i, d):
        if i in (4, 5): s.send(i, d)
        elif i == 15: s.send(7, d)
        elif i == 3: s.send(3); s.state = 'play'

    def play(s, i, d):
        s.raw.append((time.time(), i, d))
        if i == 45: s.send(28, d)
        elif i == 62: s.send(45, d)
        elif i == 11: s.send(11, struct.pack('>f', 20.))
        elif i == 50: s.send(44); s.next = time.time()
        elif i == 1:
            e, p = varint(d, 0)
            if varint(d, p + 16)[0] == 70: s.boxes[d[p:p + 16]] = e         # an interaction entity by its UUID
        elif i == 73:
            t, p = varint(d, 0); v = struct.unpack('>ddddddffi', d[p:p + 60]); s.pos = [w + (c if v[8] >> k & 1 else 0) for k, (w, c) in enumerate(zip(v[:3], s.pos))]
            s.send(0, out_varint(t) + struct.pack('>dddff', *s.pos, v[6] + (s.yaw if v[8] & 8 else 0), 0))


def main():
    pack, out = Path(sys.argv[1]).resolve(), sys.argv[2]; script = open(sys.argv[3], encoding='utf-8').read() if len(sys.argv) > 3 else DEFAULT
    port = int(re.search(r'^server-port=(\d+)', open(PROF + '/server.properties').read(), re.M)[1])
    with tempfile.TemporaryDirectory() as tmp:
        copy = Path(tmp) / 'pack'; copy.mkdir(); shutil.copytree(pack / 'data', copy / 'data'); shutil.copy(pack / 'pack.mcmeta', copy); tracer(copy)
        print(subprocess.run(['bash', SRV, 'start', str(copy)], capture_output=True, text=True).stdout.strip(), flush=True)
    try:
        c = Client(port); c.start(); until('score #fieldBuilt field matches 1', 240); until(f'entity {AV}', 20)
        console('function rlk:reset'); time.sleep(4); console('kill @e[tag=rlk_fl_dm]', 'function rigdbg:on'); marks = []; time.sleep(.5)
        for line in script.splitlines():
            k, _, v = line.partition('#')[0].strip().partition(' '); a = v.split()
            if k == 'mark': marks.append((time.time(), v))
            elif k == 'wait': time.sleep(float(v))
            elif k == 'input': c.hold(v)
            elif k == 'tap': c.hold(a[0]); time.sleep(.08); c.hold(a[1])
            elif k == 'look': c.yaw = float(v)
            elif k == 'parry': c.swap()
            elif k == 'dodge': c.drop()
            elif k == 'click':
                shield(c)
                for _ in range(int(a[0])): c.click(); time.sleep(float(a[1]))
            elif k == 'mob':
                console('kill @e[tag=recmob]', f'execute at {AV} rotated {c.yaw} 0 run summon husk ^ ^ ^{v} {{Tags:["recmob"],Silent:1b,attributes:[{{id:"minecraft:max_health",base:1024}},{{id:"minecraft:movement_speed",base:0.0}}],Health:1024f}}')
                time.sleep(.3); console(*[f'scoreboard players set @e[tag=recmob] {o} 100000' for o in ('mhpM', 'mhpC')])
            elif k == 'hit': console(f'execute as @e[tag=recmob,limit=1] run damage {AV} 4 minecraft:mob_attack by @s')
            elif k == 'cmd': console(v)
            elif k: raise SystemExit(f'unknown line: {line}')
        pickle.dump({'raw': c.raw, 'marks': marks}, open(out, 'wb')); print(out, len(c.raw), 'packets')
    finally: print(subprocess.run(['bash', SRV, 'stop'], capture_output=True, text=True).stdout.strip())


if __name__ == '__main__': main()
