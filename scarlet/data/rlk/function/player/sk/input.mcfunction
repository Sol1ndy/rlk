# 스킬의 입력 (@s = 플레이어, at @s; player/def/input 의 끝, 매 틱). 규칙: tools/dev/plan/split/skills.md 3절
#   베타 스킬은 「우클릭 + 숫자」, 버스트 스킬은 「왼쪽 Alt + 숫자」를 함께 눌렀을 때만 나간다. 우클릭만으로는(누르고 있어도) 아무것도 나가지 않고, 추가타도 같은 조합을 한 번
#   더 눌러야 나간다(사용자 12-23). 둘 다 누르고 있으면 나중에 누른 쪽이다
#   #ix 고른 칸(단축 바 슬롯 번호) · #sig 이 틱의 우클릭 신호 · #rcG 우클릭을 누르고 있다고 보는 남은 틱(2 이상 = 누르고 있음) · #prs 이 틱에 우클릭을 새로 누름 ·
#   #new 이 틱에 누른 숫자(1 ~ 4) · #q 이 틱의 베타 명령(스킬 번호, 0 = 없음) · #qb 이 틱의 버스트 명령 · #md 마지막에 누른 보조 키(1 우클릭, 2 버스트 키) ·
#   #sT 버스트 키(왼쪽 Alt; 누르고 있음 = #kB view: player/key/tick)를 누른 뒤의 틱 · #rcS 닷지 키가 끊은 우클릭이 다시 이어지기를 기다리는 틱(player/def/key_ev)
# 스킬 설명의 무대(settings/room/sk/on)에서는 손의 입력을 듣지 않는다: 보여 주기의 시계가 이 차례를 쓴다
execute if entity @s[tag=rlk_shw] run return run function rlk:settings/room/sk/hand
# 고른 칸. 패링 키를 누른 틱에는 손에 든 것이 왼손에 가 있어 오른손이 비어 있다: 앞의 값을 그대로 둔다
scoreboard players operation #ixP sk = #ix sk
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/sk/in/slot
execute unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{}}] unless items entity @s weapon.offhand *[minecraft:custom_data~{rlk_ui:{}}] run function rlk:player/sk/in/slot_n
# 우클릭의 신호(#rcI; combat/rclick_do)는 누른 틱과, 누르고 있는 동안 4틱마다 온다(앞뒤로 한 틱 흔들린다). 앞 신호에서 3 ~ 5틱 뒤의 것은 누르고 있는
# 것, 그보다 이르거나 늦은 것은 새로 누른 것(칸을 옮긴 우클릭은 언제든 새로 누른 것: in/moved). 뗀 것은 신호가 5틱 동안 없으면 안다(#rcG 1 이하)
scoreboard players operation #sig sk = #rcI sk
scoreboard players set #rcI sk 0
execute if score #rcG sk matches 1.. run scoreboard players remove #rcG sk 1
# 닷지 키는 손의 아이템을 떨어뜨려 「사용」을 끊는다: 그 뒤 몇 틱은 신호가 비거나 어긋나도 누르고 있는 것으로 본다(새로 누른 것이면 칸이 옮겨 와 in/moved 가 안다)
execute if score #rcS sk matches 1.. run scoreboard players remove #rcS sk 1
execute if score #rcS sk matches 1.. run scoreboard players set #rcG sk 3
execute if score #rcS sk matches 1.. run scoreboard players set #sgT sk 3
execute if score #sig sk matches 1 if score #rcS sk matches ..7 run scoreboard players set #rcS sk 0
scoreboard players set #prs sk 0
execute if score #sig sk matches 1 unless score #rcG sk matches 1..3 run scoreboard players set #prs sk 1
execute if score #sig sk matches 1 run scoreboard players set #rcG sk 6
# 신호가 끊겼다 다시 온 것이 분명한가(#sgN 1 = 앞 신호에서 7틱 넘게 지남): 누르고 있는 우클릭의 신호는 렉으로 한두 틱 늦을 수 있다
scoreboard players add #sgT sk 1
scoreboard players set #sgN sk 0
execute if score #sig sk matches 1 if score #sgT sk matches 7.. run scoreboard players set #sgN sk 1
execute if score #sig sk matches 1 run scoreboard players set #sgT sk 0
# 버스트 키를 누르고 있는 동안의 어긋난 신호(앞 신호에서 7틱 안)는 새로 누른 것이 아니라 누르고 있던 우클릭이다: 새로 눌렀으면 그 틱에 우클릭의 칸((나) 1번 · (가) 9번)으로
# 옮겨 왔을 것이다
execute if score #prs sk matches 1 if score #sgN sk matches 0 if score #kB view matches 1 if score #ix sk = #ixP sk unless score #lay sk matches -1..1 run scoreboard players set #prs sk 0
execute if score #prs sk matches 1 if score #sgN sk matches 0 if score #kB view matches 1 if score #lay sk matches 2.. unless score #ix sk matches 1 run scoreboard players set #prs sk 0
execute if score #prs sk matches 1 if score #sgN sk matches 0 if score #kB view matches 1 if score #lay sk matches ..-2 unless score #ix sk matches 9 run scoreboard players set #prs sk 0
# 지난 틱: 숫자(#nT) · 우클릭(#pT)을 누른 뒤. 버스트 키를 누르고 있거나 방금 뗌(#shT 1 이상)
scoreboard players add #nT sk 1
scoreboard players add #pT sk 1
execute if score #shT sk matches 1.. run scoreboard players remove #shT sk 1
execute if score #sT sk matches ..98 run scoreboard players add #sT sk 1
execute if score #kB view matches 1 unless score #shT sk matches 3 run function rlk:player/sk/in/key_b
execute if score #kB view matches 1 run scoreboard players set #shT sk 4
execute if score #prs sk matches 1 run scoreboard players set #md sk 1
# 버스트 키를 누르고 있는데 우클릭의 신호가 #inAf 틱 넘게 없다: 우클릭은 뗀 것이다(렉으로 늦는 신호와 헷갈리지 않게 넉넉히 기다린다)
execute if score #kB view matches 1 if score #md sk matches 1 if score #sgT sk > #inAf sk run scoreboard players set #md sk 2
# HUD 의 오른쪽 아래: 버스트 스킬의 판(player/hud/tick 이 읽는다)
scoreboard players set #pnB sk 0
execute if score #kB view matches 1 if score #md sk matches 2 run scoreboard players set #pnB sk 1
# 쓸 수 없는 상태: 쓰러짐 · 연출 카메라
execute if score #sC sk matches 1.. run scoreboard players remove #sC sk 1
execute if entity @s[tag=rlk_mb_camh] run scoreboard players set #sC sk 10
execute if score @s dead matches 1 run return run function rlk:player/sk/in/off
execute if score @s dthP matches 1.. run return run function rlk:player/sk/in/off
execute if entity @s[tag=rlk_mb_camh] run return run function rlk:player/sk/in/off
# 이 틱에 누른 숫자: 칸이 바뀌었거나(#ixP 0 = 아직 모름: /reload 뒤 첫 틱), 우클릭과 한꺼번에 눌러 바뀐 것이 보이지 않은 틱
scoreboard players set #new sk 0
execute if score #d1 sk matches 1.. if score #prs sk matches 1 run scoreboard players set #d1 sk 0
execute if score #d1 sk matches 1 run function rlk:player/sk/in/learn_d
execute if score #d1 sk matches 1.. run scoreboard players remove #d1 sk 1
execute if score #ixP sk matches 1.. unless score #ix sk = #ixP sk run function rlk:player/sk/in/moved
execute if score #ix sk = #ixP sk if score #sgN sk matches 1 if score #ix sk matches 2..9 if score #lay sk matches 2.. run function rlk:player/sk/in/num_b
execute if score #ix sk = #ixP sk if score #sgN sk matches 1 if score #ix sk matches 1..4 if score #lay sk matches ..-2 run function rlk:player/sk/in/merged
execute if score #prs sk matches 1 if score #ix sk matches 1 run scoreboard players set #c1 sk 1
# 버스트 키를 누르고 있고 마지막에 누른 것이 그것이면 이 숫자는 버스트 스킬이다. 막 뗀 뒤(세 틱; 둘을 한꺼번에 떼면 숫자의 칸이 버스트 키보다 두 틱 늦게 온다)에 온 숫자도: in/rel
scoreboard players set #qb sk 0
execute if score #prs sk matches 1 run scoreboard players set #md sk 1
execute if score #new sk matches 1.. if score #md sk matches 2 if score #shT sk matches 4 run scoreboard players operation #qb sk = #new sk
execute if score #new sk matches 1.. if score #md sk matches 2 if score #shT sk matches 1..3 unless score #rcG sk matches 2.. run function rlk:player/sk/in/rel
execute if score #qb sk matches 1.. run scoreboard players set #new sk 0
execute if score #sT sk matches 4 if score #sS sk matches 0 unless score #sC sk matches 1.. run function rlk:player/sk/in/still
execute if score #new sk matches 1.. run scoreboard players operation #nL sk = #new sk
execute if score #new sk matches 1.. run scoreboard players set #nT sk 0
execute if score #prs sk matches 1 run scoreboard players set #pT sk 0
execute if score #prs sk matches 1 run scoreboard players set #btU sk 0
# 명령 = 숫자 + 우클릭. 순서는 상관없다: 우클릭을 누르고 있거나 누른 지 #inAf 틱 안에 숫자, 또는 숫자를 누른 지 #inAf 틱 안에 우클릭.
# 우클릭 한 번은 명령 하나(#btU 1 = 이미 썼다). 누르고 있는 채 다른 숫자를 누르면 그 스킬이다(#lnF = 마지막 명령)
scoreboard players set #q sk 0
execute if score #new sk matches 1.. if score #btU sk matches 0 if score #rcG sk matches 2.. run scoreboard players operation #q sk = #new sk
execute if score #new sk matches 1.. if score #btU sk matches 0 if score #pT sk <= #inAf sk run scoreboard players operation #q sk = #new sk
execute if score #new sk matches 1.. if score #btU sk matches 1 if score #rcG sk matches 2.. unless score #new sk = #lnF sk run scoreboard players operation #q sk = #new sk
execute if score #prs sk matches 1 if score #q sk matches 0 if score #nT sk <= #inAf sk run scoreboard players operation #q sk = #nL sk
execute if score #q sk matches 1.. run function rlk:player/sk/in/used
# 우클릭을 기다리는 숫자(HUD 의 밝은 테)
scoreboard players set #slot sk 0
execute if score #nT sk <= #inAf sk run scoreboard players operation #slot sk = #nL sk
# 넉다운 중에는 받지 않는다
execute if score #kd sk matches 1.. run return run function rlk:player/sk/in/off
# 버스트 스킬의 명령
execute if score #qb sk matches 1.. run function rlk:player/sk/in/ask_b
# 스킬이 도는 중 · 추가타를 기다리는 중 · 그 밖
execute if score #id sk matches 1.. run function rlk:player/sk/in/run
execute if score #id sk matches 0 if score #gr sk matches 1.. if score #q sk matches 1.. run function rlk:player/sk/in/late
execute if score #id sk matches 0 if score #q sk matches 1.. run function rlk:player/sk/in/ask
# 숫자 없이 새로 누른 우클릭: 준비 자세(누르고 있는 동안만)
execute if score #prs sk matches 1 if score #q sk matches 0 if score #id sk matches 0 if score #gr sk matches 0 if score #rq sk matches 0 run scoreboard players set #rq sk 5
# 추가타 → 준비 자세 → 기억한 요청
execute if score #gr sk matches 1.. if score #fq sk matches 1 run function rlk:player/sk/in/chain
execute if score #rdy sk matches 1.. run function rlk:player/sk/in/ready
execute if score #rq sk matches 1..4 run function rlk:player/sk/in/try
execute if score #rq sk matches 11..14 run function rlk:player/sk/in/try_b
execute if score #rq sk matches 5 run function rlk:player/sk/in/stance
