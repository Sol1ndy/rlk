# 오버 드라이브가 도는 매 틱 (@s = 플레이어; player/tick, player/sk/tick 뒤). 연출 카메라에 잡힌 동안과 박자가 세계를 멈춘 틱에는 줄지 않는다
execute if entity @s[tag=rlk_mb_camh] run return 0
execute if score #btHold cb matches 1 run return 0
scoreboard players remove #od sk 1
execute if score #od sk matches ..0 run return run function rlk:player/sk/od/off
# 시전의 붉은 몸빛은 26틱 뒤에 거둔다(20틱에 반으로: player/sk/b3/tick). 곧바로 이어 쓴 퍼니싱 엣지가 제 붉은 빛을 켰으면 그쪽이 끈다
scoreboard players operation #n sk = #odL sk
scoreboard players operation #n sk -= #od sk
execute if score #n sk matches 26 unless score #id sk matches 5 run function rlk:char/motion/tint/off
# 10틱마다 몸과 칼의 옅은 붉은 기운. 시전 동작과 템페스트(몸이 사라진다) 동안은 없다
execute if score #id sk matches 7..8 run return 0
scoreboard players operation #n sk %= #10 tmp
execute if score #n sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/od
