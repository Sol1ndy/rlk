# 박자가 도는 동안 rlk:tick 의 뒤쪽(세계의 틱 · 아바타의 이동 뒤): 퍼펙트 닷지의 첫 걸음과 느린 화면
execute unless score #btK cb matches 2 run return 0
# 보스의 타격은 player/tick 뒤에 온다: 물러서는 첫 걸음을 같은 틱에(바닐라 몹의 타격이면 player/tick 이 이미 옮겼다)
execute if score #btA cb matches 0 if score #dgMv cb matches 5 as @a[tag=player,scores={dashMoveT=3},limit=1] at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_move_tick
execute unless score #btOn tmp matches 1 run return 0
# 세계가 네 틱에 한 번(0 · 4틱), 두 틱에 한 번(8 · 10틱) 도는 동안 홍련과 이펙트가 뚝뚝 끊기지 않고 그 속도로 이어 움직이게 한다
execute if score #btA cb matches 0 as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:player/def/beat/st/lead
execute if score #btA cb matches 1 if score #btLd cb matches 1 run function rlk:player/def/beat/st/lead_go
execute if score #btA cb matches 4 if score #btLd cb matches 2 run function rlk:player/def/beat/st/lead_end
# 이펙트 도구는 카드의 나이를 서버 틱의 맨 끝에 센다(boss/scarlet/fx/e/world 의 1t 예약): 그 뒤에 돈다
execute if score #btA cb matches 0 run return run schedule function rlk:player/def/beat/st/late 1t replace
execute if score #btA cb matches 4 run return run schedule function rlk:player/def/beat/st/late 1t replace
execute if score #btA cb matches 8 run return run schedule function rlk:player/def/beat/st/late 1t replace
execute if score #btA cb matches 10 run return run schedule function rlk:player/def/beat/st/late 1t replace
execute if score #btA cb matches 12 run return run schedule function rlk:player/def/beat/st/late 1t replace
execute if score #btA cb matches 1..13 if entity @e[type=minecraft:item_display,tag=rlk_bt_pf,limit=1] run function rlk:player/def/beat/st/nudge
