"""get.py <version> [resource pack zip]: 공식 클라이언트(리눅스용 라이브러리 · 소리를 뺀 에셋)를 $RLK_CLIENT/mc 에 받고 sha1 을 확인한 뒤,
$RLK_CLIENT/game 에 이 팩의 키 설정(달리기 = 왼쪽 Alt, 아이템 떨어뜨리기 = 왼쪽 Shift, 양손 바꾸기 = F, 단축 바 슬롯 1 · 2 · 8 · 9 = 우클릭 · 왼쪽 Alt · 2 · 1)과 리소스팩을 넣은 옵션 파일을 만든다. 받은 파일은 저장소에 넣지 말 것."""
import concurrent.futures as cf, hashlib, json, os, shutil, sys, urllib.request, zipfile
C = os.environ.get('RLK_CLIENT') or os.path.expanduser('~/dev_client'); R = C + '/mc'; V = sys.argv[1]


def get(url, path, sha=None):
    p = os.path.join(R, path)
    if os.path.exists(p) and (sha is None or hashlib.sha1(open(p, 'rb').read()).hexdigest() == sha): return p
    os.makedirs(os.path.dirname(p), exist_ok=True); err = None
    for _ in range(4):
        try:
            d = urllib.request.urlopen(url, timeout=60).read()
            if sha and hashlib.sha1(d).hexdigest() != sha: raise ValueError('sha1')
            open(p, 'wb').write(d); return p
        except Exception as e: err = e
    raise SystemExit(f'{url}: {err}')


def allowed(lib):
    a = not lib.get('rules')
    for x in lib.get('rules') or []:
        o = x.get('os', {})
        if o.get('name') in (None, 'linux') and o.get('arch') in (None, 'x86_64', 'amd64'): a = x['action'] == 'allow'
    return a


m = json.load(open(get('https://piston-meta.mojang.com/mc/game/version_manifest_v2.json', 'manifest.json')))
v = next(x for x in m['versions'] if x['id'] == V); j = json.load(open(get(v['url'], f'versions/{V}.json', v['sha1'])))
get(j['downloads']['client']['url'], 'client.jar', j['downloads']['client']['sha1'])
libs = [l['downloads']['artifact'] for l in j['libraries'] if allowed(l) and 'artifact' in l.get('downloads', {})]
libs = [a for a in libs if not any(s in a['path'] for s in ('natives-windows', 'natives-macos', 'aarch_64', 'arm64', 'aarch64'))]
with cf.ThreadPoolExecutor(12) as ex: list(ex.map(lambda a: get(a['url'], 'libraries/' + a['path'], a['sha1']), libs))
ai = j['assetIndex']; ix = json.load(open(get(ai['url'], f"assets/indexes/{ai['id']}.json", ai['sha1'])))
obs = sorted({o['hash'] for k, o in ix['objects'].items() if not k.startswith('minecraft/sounds/')})
with cf.ThreadPoolExecutor(24) as ex: list(ex.map(lambda h: get(f'https://resources.download.minecraft.net/{h[:2]}/{h}', f'assets/objects/{h[:2]}/{h}', h), obs))
json.dump({'version': V, 'index': ai['id'], 'libs': [a['path'] for a in libs]}, open(R + '/libs.json', 'w'))
G = C + '/game'; os.makedirs(G + '/resourcepacks', exist_ok=True); packs = ['vanilla']
if len(sys.argv) > 2: shutil.copy(sys.argv[2], G + '/resourcepacks/'); packs.append('file/' + os.path.basename(sys.argv[2]))
if not os.path.exists(G + '/options.txt') or len(sys.argv) > 2:
    dv = json.loads(zipfile.ZipFile(R + '/client.jar').read('version.json'))['world_version']  # 없으면 옛 형식으로 읽혀 설정이 버려진다
    open(G + '/options.txt', 'w').write('\n'.join([f'version:{dv}', 'lang:ko_kr', 'guiScale:2', 'renderDistance:12', 'maxFps:120', 'enableVsync:false', 'pauseOnLostFocus:false', 'tutorialStep:none',
        'skipMultiplayerWarning:true', 'joinedFirstServer:true', 'onboardAccessibility:false', 'soundCategory_master:0.0', 'narrator:0', 'resourcePacks:' + json.dumps(packs),
        'key_key.sprint:key.keyboard.left.alt', 'key_key.drop:key.keyboard.left.shift', 'key_key.swapOffhand:key.keyboard.f', 'key_key.jump:key.keyboard.f', 'key_key.sneak:key.keyboard.space', 'key_key.inventory:key.keyboard.unknown',
        'key_key.hotbar.1:key.mouse.right', 'key_key.hotbar.2:key.keyboard.left.alt', 'key_key.hotbar.8:key.keyboard.2', 'key_key.hotbar.9:key.keyboard.1']) + '\n')
print(V, 'libraries', len(libs), 'assets', len(obs), 'packs', packs)
