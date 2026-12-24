#!/usr/bin/env python3
"""Headless 26.3 (protocol 777) client for server-side measurement: logs in to an offline-mode server without compression,
keeps the connection alive, and plays a small script of inputs. Nothing is rendered or simulated on this side.

usage: bot.py <port> <name> <script file> [<stats json>]
script lines (one per 50 ms tick unless noted):   # comment
  wait <ticks>
  input <flags>          flags: any of f b l r j s p (forward back left right jump sneak sprint) or '-' for none
  look <yaw> <pitch>     absolute; 'turn <dyaw> <ticks>' turns evenly over the ticks
  slot <0-8>
  attack <ticks> <every> left-click (attack) the nearest interaction entity the bot has seen, every <every> ticks
  use <ticks> <every>    right-click (use item) every <every> ticks
  swapf                  the F key (swap item with offhand)
  drop                   the drop key (one item): the dodge key of scarlet/ (the sprint key is its burst key)
  mark <label>           starts a section: prints 'MARK <label> <unix time>' and the finished section's 'STAT' line — the server's
                         own per-tick time (the F3 TPS chart's data, dedicated_server_tick_time) — n avg p50 p95 max, ticks over 50 ms
  cmd <chat command>     as the op player;  con <console command>;  sh <shell command>
  until <ticks> <cond>   waits until the server says the condition holds, at most <ticks>: every 20 ticks the console runs
                         `execute <cond> run say UNTIL_<n>` and the bot looks for that line in $RLK_DEV/mcprof/run.log (srv.sh's log);
                         prints 'UNTIL ok <ticks waited>' or 'UNTIL timeout'. Example: until 2400 if score #fieldBuilt field matches 1
  quit
Counts every clientbound packet by id per 'mark' section into the stats json.
A vanilla death (player_combat_kill) is answered at once with the respawn request (client_command 0) and the respawn with
player_loaded, as a client does under the gamerule immediate_respawn (the scarlet/ pack sets it): prints 'DIED' / 'RESPAWN'.
BOT_TEXT=1 also prints the titles, subtitles and system chat lines the bot receives ('TITLE' / 'SUBTITLE' / 'CHAT', control
characters of the encoded text shown as '|').
"""
import socket, struct, sys, time, json, hashlib, uuid, select, subprocess, os

PROTO = 777
FIFO = os.environ['RLK_DEV'] + '/mcprof/in.fifo'
LOG = os.environ['RLK_DEV'] + '/mcprof/run.log'
TEXT = os.environ.get('BOT_TEXT') == '1'

def vi(n):
    n &= 0xFFFFFFFF; o = b''
    while True:
        b = n & 0x7F; n >>= 7
        if n: o += bytes([b | 0x80])
        else: return o + bytes([b])

def rvi(buf, p):
    n = 0; s = 0
    while True:
        b = buf[p]; p += 1
        n |= (b & 0x7F) << s; s += 7
        if not b & 0x80: break
    if n & 0x80000000: n -= 1 << 32
    return n, p

def st(s):
    b = s.encode(); return vi(len(b)) + b

class Conn:
    def __init__(self, port):
        self.s = socket.create_connection(('127.0.0.1', port)); self.s.setsockopt(socket.IPPROTO_TCP, socket.TCP_NODELAY, 1)
        self.buf = b''
    def send(self, pid, data=b''):
        body = vi(pid) + data; self.s.sendall(vi(len(body)) + body)
    def pump(self, timeout):
        """returns the list of (id, payload) that are complete after waiting at most timeout seconds"""
        out = []
        r, _, _ = select.select([self.s], [], [], timeout)
        if r:
            d = self.s.recv(1 << 20)
            if not d: raise EOFError('server closed')
            self.buf += d
        while True:
            try:
                n, p = rvi(self.buf, 0)
            except IndexError:
                break
            if len(self.buf) < p + n: break
            pk = self.buf[p:p + n]; self.buf = self.buf[p + n:]
            pid, q = rvi(pk, 0); out.append((pid, pk[q:]))
        return out

def main():
    port = int(sys.argv[1]); name = sys.argv[2]; script = [l.split() for l in open(sys.argv[3]) if l.strip() and not l.startswith('#')]
    statf = sys.argv[4] if len(sys.argv) > 4 else None
    h = bytearray(hashlib.md5(('OfflinePlayer:' + name).encode()).digest()); h[6] = (h[6] & 0x0f) | 0x30; h[8] = (h[8] & 0x3f) | 0x80
    u = uuid.UUID(bytes=bytes(h))
    c = Conn(port)
    c.send(0, vi(PROTO) + st('127.0.0.1') + struct.pack('>H', port) + vi(2))
    c.send(0, st(name) + u.bytes)
    state = 'login'; stats = {}; sec = 'pre'; cnt = {}; nbytes = 0
    inter = {}; myid = None; types = {}
    yaw = 0.0; pitch = 0.0; flags = 0; lastflags = None; pos = [0.0, 0.0, 0.0]
    pc = 0; busy = None; t_next = None; tick = 0; seq = 0; ms = []; un = 0
    INTERACTION_TYPE = None
    def flush_sec():
        nonlocal cnt, nbytes, ms
        stats[sec] = {'packets': cnt, 'bytes': nbytes, 'ticks': tick, 'ms': ms}
        if ms:
            a = sorted(ms); n = len(a)
            print('STAT %-14s n=%d avg %.1f p50 %.1f p95 %.1f max %.1f | over50 %d | top %s' % (sec, n, sum(a) / n, a[n // 2], a[int(n * .95)], a[-1], sum(1 for v in a if v > 50), ' '.join('%.0f' % v for v in a[-4:][::-1])), flush=True)
        cnt = {}; nbytes = 0; ms = []
    while True:
        to = 0.5 if t_next is None else max(0.0, t_next - time.time())
        for pid, d in c.pump(to):
            if state == 'login':
                if pid == 0: print('DISCONNECT login', d[:200]); return
                if pid == 3: print('compression is on: set network-compression-threshold=-1'); return
                if pid == 2: c.send(3); state = 'config'; c.send(0, st('en_us') + bytes([10]) + vi(0) + b'\x01' + b'\x7f' + vi(1) + b'\x00' + b'\x01' + vi(0))
            elif state == 'config':
                if pid == 2: print('DISCONNECT config', d[:200]); return
                elif pid == 4: c.send(4, d)
                elif pid == 5: c.send(5, d)
                elif pid == 15: c.send(7, d)
                elif pid == 3: c.send(3); state = 'play'; print('PLAY', time.time(), flush=True)
            else:
                cnt[pid] = cnt.get(pid, 0) + 1; nbytes += len(d)
                if pid == 45: c.send(28, d)
                elif pid == 62: c.send(45, d)
                elif pid == 73:
                    tid, q = rvi(d, 0); x, y, z, dx, dy, dz, yr, xr, rel = struct.unpack('>ddddddffi', d[q:q + 60])
                    if rel & 1: x += pos[0]
                    if rel & 2: y += pos[1]
                    if rel & 4: z += pos[2]
                    if rel & 8: yr += yaw
                    if rel & 16: xr += pitch
                    pos = [x, y, z]; yaw = yr; pitch = xr
                    c.send(0, vi(tid) + struct.pack('>dddff', x, y, z, yr, xr))
                elif pid == 11: c.send(11, struct.pack('>f', 20.0))
                elif pid == 50:
                    myid = struct.unpack('>i', d[:4])[0]; c.send(44); t_next = time.time(); c.send(23, vi(1) + vi(0))
                elif pid == 30:
                    n, q = rvi(d, 0); v = struct.unpack('>%dq' % n, d[q:q + 8 * n])
                    if d[q + 8 * n] == 0 and n >= 2: ms.append(v[1] / 1e6)
                elif pid == 32: print('DISCONNECT play', d[:300]); flush_sec(); json.dump(stats, open(statf, 'w')) if statf else None; return
                elif pid == 1:
                    eid, p = rvi(d, 0); p += 16; ty, p = rvi(d, p); x, y, z = struct.unpack('>ddd', d[p:p + 24])
                    types[eid] = ty; inter[eid] = (ty, x, y, z)
                elif pid == 78:
                    n, p = rvi(d, 0)
                    for _ in range(n):
                        e, p = rvi(d, p); inter.pop(e, None)
                elif pid == 120: c.send(16); state = 'config'
                # player_combat_kill (69) -> client_command PERFORM_RESPAWN (12, action 0); respawn (84) -> player_loaded (44)
                elif pid == 69: print('DIED tick', tick, flush=True); c.send(12, vi(0))
                elif pid == 84: print('RESPAWN tick', tick, flush=True); c.send(44)
                elif TEXT and pid in (114, 116, 124):
                    txt = ''.join(ch if ch >= ' ' and ch != '\x7f' else '|' for ch in d.decode('utf-8', 'replace'))
                    print({116: 'TITLE', 114: 'SUBTITLE', 124: 'CHAT'}[pid], 'tick', tick, txt[:400], flush=True)
        if state != 'play' or t_next is None or time.time() < t_next: continue
        # one client tick
        t_next += 0.05; tick += 1
        if tick % 100 == 0: c.send(23, vi(1) + vi(0))
        if busy is None:
            if pc >= len(script): busy = ['wait', 10 ** 9]
            else:
                a = script[pc]; pc += 1
                if a[0] == 'wait': busy = ['wait', int(a[1])]
                elif a[0] == 'input':
                    flags = sum({'f': 1, 'b': 2, 'l': 4, 'r': 8, 'j': 16, 's': 32, 'p': 64}.get(ch, 0) for ch in a[1])
                elif a[0] == 'look': yaw = float(a[1]); pitch = float(a[2])
                elif a[0] == 'turn': busy = ['turn', int(a[2]), float(a[1]) / int(a[2])]
                elif a[0] == 'slot': c.send(54, struct.pack('>h', int(a[1])))
                elif a[0] == 'attack': busy = ['attack', int(a[1]), int(a[2])]
                elif a[0] == 'use': busy = ['use', int(a[1]), int(a[2])]
                # player_action (41): action enum, block pos, direction byte, sequence. 26.3's enum (javap): START_DESTROY_BLOCK 0,
                # CHANGE_DESTROY_DIRECTION 1 (new), ABORT 2, STOP 3, DROP_ALL 4, DROP 5, RELEASE_USE_ITEM 6, SWAP_ITEM_WITH_OFFHAND 7, STAB 8
                elif a[0] == 'swapf': c.send(41, vi(7) + struct.pack('>q', 0) + b'\x00' + vi(seq)); seq += 1
                elif a[0] == 'drop': c.send(41, vi(5) + struct.pack('>q', 0) + b'\x00' + vi(seq)); seq += 1
                elif a[0] == 'mark':
                    flush_sec(); sec = a[1]; print('MARK', a[1], time.time(), flush=True)
                elif a[0] == 'cmd': c.send(7, st(' '.join(a[1:])))
                elif a[0] == 'con': open(FIFO, 'w').write(' '.join(a[1:]) + '\n')
                elif a[0] == 'sh': subprocess.Popen(' '.join(a[1:]), shell=True, env={k: v for k, v in os.environ.items() if k not in ('JAVA_TOOL_OPTIONS', '_JAVA_OPTIONS')}, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
                elif a[0] == 'itype': INTERACTION_TYPE = int(a[1])
                elif a[0] == 'until':
                    un += 1; busy = ['until', int(a[1]), ' '.join(a[2:]), 'UNTIL_%d_%d' % (os.getpid(), un), os.path.getsize(LOG), 0]
                elif a[0] == 'quit':
                    flush_sec()
                    if statf: json.dump(stats, open(statf, 'w'))
                    return
        if busy:
            busy[1] -= 1
            if busy[0] == 'turn': yaw += busy[2]
            elif busy[0] == 'attack' and busy[1] % busy[2] == 0:
                cand = [e for e, v in inter.items() if INTERACTION_TYPE is None or v[0] == INTERACTION_TYPE]
                for e in cand[:40]: c.send(1, vi(e))   # attack
            elif busy[0] == 'use' and busy[1] % busy[2] == 0:
                c.send(67, vi(0) + vi(seq) + struct.pack('>ff', yaw, pitch)); seq += 1
            elif busy[0] == 'until':
                busy[5] += 1
                if busy[5] % 20 == 1: open(FIFO, 'w').write('execute %s run say %s\n' % (busy[2], busy[3]))
                elif busy[5] % 20 == 10:
                    with open(LOG, 'rb') as f:
                        f.seek(busy[4]); found = ('] ' + busy[3]).encode() in f.read()
                    if found: print('UNTIL ok', busy[5], flush=True); busy = None
                if busy and busy[1] <= 0: print('UNTIL timeout', busy[5], flush=True)
            if busy and busy[1] <= 0: busy = None
        if flags != lastflags: c.send(43, bytes([flags])); lastflags = flags
        c.send(32, struct.pack('>ffB', yaw, pitch, 1))
        c.send(13)

main()
