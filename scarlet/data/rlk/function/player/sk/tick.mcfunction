# 스킬의 시계 (@s = 플레이어; player/tick, char/motion/tick 바로 뒤, 매 틱)
# 날아가는 검기: 스킬이 풀린 뒤에도 난다. 박자가 세계를 멈춘 틱에는 선다
execute unless score #btHold cb matches 1 if entity @e[type=minecraft:marker,tag=rlk_sk_wv,limit=1] run function rlk:player/sk/wave/tick
execute if score #gr sk matches 1.. run scoreboard players remove #gr sk 1
execute if score #id sk matches 0 run return 0
# 다른 동작이 클립을 가져갔으면 스킬도 끝(개발자 모드는 아바타도 클립도 없이 시계만 돈다)
execute if entity @e[tag=rlk_av,limit=1] unless score @s pmClip = #clip sk run return run function rlk:player/sk/stop
# 실드 브레이커가 7틱의 자세로 서서 우클릭을 떼는지 보는 중(player/sk/s3/hold)
execute if score #hd sk matches 1 run return run function rlk:player/sk/s3/hold
# 히트 스톱으로 클립이 선 틱에는 이 시계도 선다: #t = 클립의 pmTick
execute if score #pmHold tmp matches 1 if entity @e[tag=rlk_av,limit=1] run return 0
scoreboard players add #t sk 1
execute if score #id sk matches 1 if score #st sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s1/tick
execute if score #id sk matches 1 if score #st sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s1/tick2
execute if score #id sk matches 2 if score #st sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s2/tick
execute if score #id sk matches 2 if score #st sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s2/tick2
execute if score #id sk matches 3 if score #st sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s3/tick2
execute if score #id sk matches 3 if score #st sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s3/tick
execute if score #id sk matches 4 if score #st sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s4/tick
execute if score #id sk matches 4 if score #st sk matches 1 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/s4/tick2
execute if score #id sk matches 5 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/b1/tick
execute if score #id sk matches 6 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/b2/tick
execute if score #id sk matches 7 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/b3/tick
execute if score #id sk matches 8 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/b4/tick
# 전진은 작은 적의 앞에서 멈춘다(보스의 몸 앞에서는 player/step_body 가 멈춘다)
execute if score @s stepT matches 1.. if score #spV sk matches 1.. at @e[tag=rlk_body,limit=1] rotated ~ 0 positioned ^ ^ ^0.9 if entity @e[tag=rlk_mob,tag=!rlk_mb_body,distance=..0.8,limit=1] run scoreboard players set @s stepT 0
# 슈퍼아머
execute if score #sa sk matches 1 if score #t sk >= #saE sk run function rlk:player/sk/sa_end
scoreboard players operation #n sk = #t sk
scoreboard players operation #n sk %= #4 tmp
execute if score #sa sk matches 1 if score #n sk matches 0 at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/sa
execute if score #t sk >= #out sk run function rlk:player/sk/out
