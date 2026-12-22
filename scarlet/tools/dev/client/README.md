# tools/dev/client — 진짜 26.3 클라이언트를 화면 없는 기계에서

팩을 실제로 보이는 그대로 확인한다: 텍스처 · 조명 · 화면 글 · 키 입력까지. 공식 클라이언트를 가상 화면(Xvfb)에서 소프트웨어 Vulkan(lavapipe)으로 돌리고, 키와 마우스는 `xdotool`
로 누르고, 명령은 시험 서버(`tools/dev/prof/srv.sh`)의 콘솔로 보낸다. 초당 약 10프레임이라 영상은 서버를 초당 5틱으로 돌려 찍고 4배로 튼다. 서버 없이 보이는 것만
빠르게 보려면 `tools/dev/avatar/`, 부하와 논리는 `tools/dev/prof/`.

준비(기계마다 한 번). 데비안 · 우분투의 꾸러미와, 시험 서버(`tools/dev/prof/README.md` 의 Setup; `RLK_DEV` 폴더)가 필요하다.

```bash
apt-get install -y xvfb xdotool imagemagick ffmpeg mesa-vulkan-drivers libegl1 libegl-mesa0
```

```bash
export RLK_DEV=/home/user/dev RLK_CLIENT=$HOME/dev_client
python3 tools/dev/client/get.py 26.3 <리소스팩 zip>   # 공식 파일을 받고 sha1 을 확인(약 2분), 옵션에 이 팩의 키 설정과 리소스팩
```

받은 클라이언트 파일은 저장소에 넣거나 나누지 않는다. 로그인은 하지 않는다: 접속 이름 `Bot`(오프라인), 로그인 서버 주소는 막아 둔다.

| 스크립트 | 하는 일 |
|---|---|
| `run.sh start [W H]` · `stop` · `shot <png>` · `probe` | 클라이언트를 켜고 끔 · 화면 한 장 · `feel.py` 가 쓰는 `probe.jar` 만들기 |
| `drv.py join [월드 폴더]` · `shot` · `con <명령>` · `leave` | 서버와 클라이언트를 함께 켜고 들어가 F5 까지. 새 월드면 맵이 지어질 때까지 기다린다. 함수(`arena` · `film` · `cut` · `score` …)는 가져다 쓴다 |
| `fight.py <out.mp4> <초> [시험 번호]` | 홍련전을 진짜 키로 싸우며 찍음(막을 수 있는 타격은 퍼펙트 패링, 없는 것은 닷지) |
| `room.py` | 사망 공간에서 어느 키로도 움직이지 않는지, 「돌아가기」가 듣는지 |
| `feel.py [팩] [월드]` | 조작 지연을 화면에서 잼: 누른 때부터 화면이 움직인 첫 프레임까지, 미끄러지는 거리, 닷지 중 멈칫하는 시간. `run.sh probe` 를 먼저 |

주의

- 한 기계에 시험 서버는 하나만 켠다(포트 · 월드 폴더를 같이 쓴다). `loadcheck.sh` 는 자바를 모두 끄므로 클라이언트를 끈 뒤에 돌린다.
- 데이터팩은 켤 때 월드로 복사된다. 고친 뒤에는 `/reload` 가 아니라 `drv.py join` 을 다시 한다.
- 첫 사망 · 첫 먼 이동은 청크를 읽느라 화면이 1 ~ 2초 늦다. 이 기계가 느린 것이다: 재기 전에 한 번 다녀온다.
