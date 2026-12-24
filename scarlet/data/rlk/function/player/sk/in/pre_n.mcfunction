# 키 설정을 아직 모르는데(#lay -1 ~ 1) 버스트 키 바로 앞에 9 · 8번 칸으로 왔다 (player/sk/in/pre): 우클릭 · 좌클릭 · 버스트 키가 옮긴 것이 아니면(#tmB, player/sk/in/moved; 그 뒤에
# 우클릭 신호도 없음) (나)의 숫자 1 · 2 를 먼저 누른 것이다. (나)임을 안다: 새 월드에서 처음 쓰는 버스트 스킬도 숫자부터 눌러 나간다
execute store result score #tmD sk run time query gametime
scoreboard players operation #tmD sk -= #tmB sk
execute unless score #tmD sk matches 1..3 run return 0
execute if score #sgT sk < #tmD sk run return 0
scoreboard players set #lay sk 2
scoreboard players set #nL sk 1
execute if score #ix sk matches 8 run scoreboard players set #nL sk 2
scoreboard players operation #nT sk = #tmD sk
