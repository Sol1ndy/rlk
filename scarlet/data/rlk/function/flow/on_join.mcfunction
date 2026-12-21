# 흐름 훅: 플레이어가 들어옴 (@s = 'player' 태그의 플레이어, at @s). 지금은 아무것도 하지 않는다(흐름 레인이 채운다: 시작 화면 · 대기실 · 전투 시작 등).
# 예전에 로비가 플레이어를 받던(lobby/go) 자리에서 부른다:
#   player/join/first   처음 접속한 플레이어가 이미 'player' 태그를 가졌을 때
#   player/join/rejoin  'player' 태그의 플레이어가 다시 접속했을 때
#   player/join/claim   'player' 태그가 아무에게도 없고 접속한 사람이 한 명뿐이라 그 사람이 태그를 받았을 때(player/reset_one 뒤)
#   rlk:load            /reload · 서버 시작 때 'player' 태그의 플레이어가 있으면
# 네 곳 모두 홍련 전투 밖에서만 부른다(#spOn · #mbLive mb 가 1 이 아닐 때). 전투 중 재접속은 보스 쪽 멈춤 · 재개가 맡는다.
# 전투를 시작하려면: function rlk:mboss/sp/start {id:"scarlet"} (경기장 준비 · 입장은 엔진이 한다; README 「흐름 훅」)
