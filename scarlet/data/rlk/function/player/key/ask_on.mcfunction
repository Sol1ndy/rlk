# 막 눌린 웅크리기(#kT 1) · 달리기(#kT 2) 입력이 버스트 키인지 SPACE 인지 보기 시작한다 (@s = 플레이어; player/key/sneak · sprint)
# 버스트 키에는 「단축 바 슬롯 2」도 걸려 있어(README 11.8) 한두 틱 안에 고른 칸이 그리로 옮겨 온다. SPACE 는 칸을 옮기지 않는다
# 칸을 볼 수 없는 때(관전 모드 · 쓰러짐 · 스킬 설명의 무대)에는 보지 않는다. 둘을 한꺼번에 누르면(#kQ 3) 어느 쪽의 칸인지 가릴 수 없다
execute if entity @s[gamemode=spectator] run return 0
execute if score @s dead matches 1 run return 0
execute if entity @s[tag=rlk_shw] run return 0
execute if score #kQ view matches 1.. run return run scoreboard players set #kQ view 3
scoreboard players operation #kQ view = #kT view
scoreboard players set #kQt view 0
# 누르기 앞의 칸
scoreboard players operation #kQs view = #ix sk
