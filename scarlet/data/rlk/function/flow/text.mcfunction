# 흐름의 안내 글 표(한 곳). 지금은 비어 있다: 화면에도 채팅에도 아무 글이 뜨지 않는다. 글을 넣으려면 이 파일의 맨 아래에
#   data modify storage rlk:flow txt.<키> set value ...
# 를 한 줄씩 더한다. 있는 키만 그 자리에 뜬다(부르는 쪽은 고칠 것이 없다). 키와 나오는 곳:
#   f5            채팅: 처음 자리에 설 때(flow/intro) · 맵 짓기를 기다리기 시작할 때(flow/hold/start) · 다시 접속할 때(flow/on_join, 싸우는 중이면
#                 player/join/rejoin). 클라이언트가 1인칭으로 시작하는 순간들이다
#   keys          채팅: 첫 공터를 깰 때까지 들어올 때마다(flow/keys)
#   prep          액션바: 맵을 짓는 동안의 진행 숫자(「37%」) 바로 앞(flow/hold/tick)
#   z0            처음 자리에 섰을 때(flow/intro)
#   z1 z2 z3 z4   그 공터의 싸움이 시작될 때(flow/zone/start)
#   open          공터 1 ~ 3 을 깼을 때, open4 는 공터 4 를 깨 경기장이 열렸을 때(flow/zone/clear)
#   clear         홍련을 이긴 뒤 조작이 돌아왔을 때(flow/clear/show). 이긴 월드에 다시 들어오면 c 만 다시(flow/on_join). 다시 하기 버튼은 c 안의 글에
#                 click_event:{action:"run_command",command:"/trigger flRetry set 1"} (1 다시 도전 · 2 처음부터: flow/retry)
# f5 · keys · prep 은 글(컴포넌트) 하나, 나머지는 {t:큰 제목, s:아랫줄, c:채팅 한 줄} 이고 셋 가운데 있는 것만 뜬다(flow/say_now). 글마다
# font:"minecraft:default" 를 적고, 키 이름은 keybind 컴포넌트로 쓴다(플레이어가 바꾼 키가 그대로 보임).
# 홍련전 안에서는 아무것도 띄우지 않는다(README 9절 「팁 금지」). 홍련의 대사 · 이름 등 다른 글의 자리는 README 「글자를 넣는 곳」.
data modify storage rlk:flow txt set value {}
