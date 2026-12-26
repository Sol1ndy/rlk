"""drv.py: 진짜 클라이언트(run.sh)와 시험 서버(tools/dev/prof/srv.sh)를 함께 몬다. 키 · 마우스는 xdotool, 명령은 서버 콘솔.
환경: RLK_CLIENT, RLK_DEV, RLK_DISPLAY(가상 화면 번호, 기본 77: 둘을 함께 돌릴 때만 바꾼다). 느린 기계에서도 부드러운 영상은 서버를 초당 5틱으로 돌리고 찍은 뒤 4배로 튼다(film · cut)."""
import os, re, shutil, subprocess, sys, time
H = os.path.dirname(os.path.abspath(__file__)); PACK = os.path.abspath(H + '/../../..'); SRV = PACK + '/tools/dev/prof/srv.sh'
C = os.environ.get('RLK_CLIENT') or os.path.expanduser('~/dev_client'); P = os.environ['RLK_DEV'] + '/mcprof'; X = ':' + os.environ.get('RLK_DISPLAY', '77'); E = dict(os.environ, DISPLAY=X); S = 4.0; MK = [int(time.time()) % 100000]


def x(*a): subprocess.run(['xdotool', *map(str, a)], env=E, check=False)
def down(k): x('keydown', k)
def up(k): x('keyup', k)
def key(k, t=.06): down(k); time.sleep(t); up(k)
def click(b=1): x('click', b)
def shot(f): subprocess.run(['import', '-window', 'root', f], env=E)
def con(*c):
    for l in c: open(P + '/in.fifo', 'w').write(l + '\n')
def look(yaw, pitch): con(f'rotate Bot {yaw} {pitch}')


def ask(*c, wait=1.0):
    """명령을 보내고 대답이 다 올 때까지 기다린다(콘솔은 틱마다 한 번 읽히므로 서버가 느리면 대답도 늦다)."""
    f = P + '/run.log'; n = os.path.getsize(f); MK[0] += 1; con(*c, f'scoreboard players get #mk{MK[0]} tmp'); t = time.monotonic(); b = ''
    while time.monotonic() - t < wait:
        s = open(f, errors='replace'); s.seek(n); b = s.read()
        if f'#mk{MK[0]};' in b: break
        time.sleep(.008)
    return b


def score(h, o):
    m = re.search(r' has (-?\d+) \[', ask(f'scoreboard players get {h} {o}')); return int(m.group(1)) if m else None


def join(pack=PACK, world=None, size=(1280, 720), agent=''):
    """서버를 켜고(world = 지어 둔 월드 폴더, 없으면 지금 월드) 클라이언트로 들어가 F5 를 누른다."""
    subprocess.run(['bash', H + '/run.sh', 'stop']); subprocess.run(['bash', SRV, 'stop'])
    if world: shutil.rmtree(P + '/world', ignore_errors=True); shutil.copytree(world, P + '/world', symlinks=True)
    shutil.rmtree(P + '/world/datapacks', ignore_errors=True); subprocess.run(['bash', SRV, 'start', os.path.abspath(pack)], check=True, env=dict(os.environ, PROF_MAX=os.environ.get('PROF_MAX', '1800')))
    port = re.search(r'^server-port=(\d+)', open(P + '/server.properties').read(), re.M).group(1)
    subprocess.run(['bash', H + '/run.sh', 'start', *map(str, size)], env=dict(os.environ, PORT=port, AGENT=agent), check=True); t = time.monotonic()
    while 'joined the game' not in open(P + '/run.log', errors='replace').read():
        if time.monotonic() - t > 300: raise SystemExit('접속하지 못함: ' + C + '/run/client.log')
        time.sleep(.5)
    while score('#flPl', 'fl') != 1: time.sleep(1)  # 새 월드면 맵을 짓는 동안
    if (score('#flSy', 'fl') or 9) < 4: con('function rlk:flow/test/story {s:4}')  # 새 월드의 설정과 오프닝을 지나 길의 처음에 선다
    time.sleep(6); key('F5'); time.sleep(1)


def leave(): subprocess.run(['bash', H + '/run.sh', 'stop']); subprocess.run(['bash', SRV, 'stop'])


def arena():
    """어디서든(사망 공간에서도) 경기장으로 걸어 들어가 등장 장면을 건너뛴다. 돌아올 때 홍련전이 돌고 있다."""
    con('tick rate 20'); t = time.monotonic()
    while (score('Bot', 'dthP') or 0) >= 1 and time.monotonic() - t < 25:
        if score('Bot', 'dthP') == 2 and (score('Bot', 'dthT') or 0) > 85:
            look(0, 57.6); time.sleep(.4); click(1); time.sleep(3)      # 시선이 돈 만큼 포인터가 움직인다(한가운데 = 42도 숙인 시선): 이만큼 숙이면 「돌아가기」 위
        time.sleep(.3)
    con('scoreboard players set Bot curHealth 268', 'function rlk:flow/test/arena'); time.sleep(3.2); look(180, 4); time.sleep(.6); key('w', 4); t = time.monotonic()
    while score('#ph', 'hr') != 1:
        if time.monotonic() - t > 30: raise SystemExit('홍련전이 시작되지 않음')
        if (score('#sq', 'hr') or 0) > 25: key('space', 1.5)
        time.sleep(.2)
    con('scoreboard players set Bot curHealth 268')


def rec(f, sec, fps=24, size='1280x720'):
    return subprocess.Popen(['ffmpeg', '-y', '-loglevel', 'error', '-f', 'x11grab', '-framerate', str(fps), '-video_size', size, '-i', X, '-t', str(sec), '-c:v', 'libx264',
                             '-preset', 'ultrafast', '-qp', '18', f], env=E)


def film(f, sec): con('tick rate 5'); return rec(f + '.raw.mp4', sec * S)


def cut(f, a=0, b=None, crf=26):
    con('tick rate 20'); subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-ss', str(a * S), *(['-t', str((b - a) * S)] if b else []), '-i', f + '.raw.mp4', '-vf',
        f'setpts=(PTS-STARTPTS)/{S:g},fps=30', '-c:v', 'libx264', '-preset', 'veryfast', '-crf', str(crf), '-pix_fmt', 'yuv420p', '-movflags', '+faststart', f], check=True); os.remove(f + '.raw.mp4')


if __name__ == '__main__':  # python3 drv.py join [월드 폴더] | shot <png> | con <명령> | leave
    a = sys.argv[1:]
    if a[0] == 'join': join(world=a[1] if len(a) > 1 else None)
    elif a[0] == 'shot': shot(a[1])
    elif a[0] == 'con': print(ask(' '.join(a[1:])))
    elif a[0] == 'leave': leave()
