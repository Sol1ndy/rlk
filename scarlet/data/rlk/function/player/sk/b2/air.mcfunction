# 라이징 브레이크의 몸 (@s = 플레이어; player/tick, char/motion/tick 바로 앞, #id 6 인 매 틱): 뛰어오름 · 공중에서 멈춤 · 내려옴을 아바타의 Motion 으로 적는다. 벽 · 천장 · 땅에서
# 막히는 것은 게임의 물리가 한다. 적은 값은 이 틱의 끝에 움직이고 다음 틱의 자세와 함께 보인다. #tn = 이 틱에 보일 자세
execute unless entity @e[tag=rlk_av,limit=1] run return 0
execute unless score @s pmClip = #clip sk run return 0
scoreboard players operation #tn sk = #t sk
scoreboard players add #tn sk 1
execute unless score #tn sk matches 3..34 run return 0
# 내려오다 땅에 닿았으면 바로 34틱의 충격으로. 33틱까지 닿지 않았으면 그 자세로 서서 더 내려간다(길어야 40틱)
execute if score #tn sk matches 27.. as @e[tag=rlk_av,limit=1] if predicate rlk:on_ground run scoreboard players set #tn sk 99
execute if score #tn sk matches 34 run scoreboard players add #fall sk 1
execute if score #tn sk matches 34 if score #fall sk matches 41.. run scoreboard players set #tn sk 99
execute if score #tn sk matches 99 run return run function rlk:player/sk/b2/down
execute if score #tn sk matches 34 run scoreboard players set @s pmHs 1
# 위아래 한 틱의 거리(칸 × 10000): 3 ~ 11틱에 5칸을 오르고, 26 ~ 33틱에 내려온다
scoreboard players set #vy sk 0
execute if score #tn sk matches 3..4 run scoreboard players set #vy sk 9500
execute if score #tn sk matches 5 run scoreboard players set #vy sk 8500
execute if score #tn sk matches 6 run scoreboard players set #vy sk 7000
execute if score #tn sk matches 7 run scoreboard players set #vy sk 5500
execute if score #tn sk matches 8 run scoreboard players set #vy sk 4000
execute if score #tn sk matches 9 run scoreboard players set #vy sk 3000
execute if score #tn sk matches 10 run scoreboard players set #vy sk 2000
execute if score #tn sk matches 11 run scoreboard players set #vy sk 1000
execute if score #tn sk matches 26 run scoreboard players set #vy sk -1000
execute if score #tn sk matches 27 run scoreboard players set #vy sk -2500
execute if score #tn sk matches 28 run scoreboard players set #vy sk -4500
execute if score #tn sk matches 29 run scoreboard players set #vy sk -6500
execute if score #tn sk matches 30 run scoreboard players set #vy sk -8000
execute if score #tn sk matches 31 run scoreboard players set #vy sk -9000
execute if score #tn sk matches 32 run scoreboard players set #vy sk -9500
execute if score #tn sk matches 33.. run scoreboard players set #vy sk -10000
# 가로: 오르는 동안 떨어질 자리의 40 %까지, 내려오기 시작할 때 다시 재어 나머지를 간다
execute if score #tn sk matches 3 run function rlk:player/sk/b2/way {f:2.6}
execute if score #tn sk matches 3 run function rlk:player/sk/b2/way_up
execute if score #tn sk matches 12 run scoreboard players set #hx sk 0
execute if score #tn sk matches 12 run scoreboard players set #hz sk 0
execute if score #tn sk matches 26 run function rlk:player/sk/b2/way {f:1.6}
execute if score #tn sk matches 26 run function rlk:player/sk/b2/way_down
execute if score #tn sk matches 34 run scoreboard players set #hx sk 0
execute if score #tn sk matches 34 run scoreboard players set #hz sk 0
execute store result storage rlk:skill b2.x double 0.0001 run scoreboard players get #hx sk
execute store result storage rlk:skill b2.y double 0.0001 run scoreboard players get #vy sk
execute store result storage rlk:skill b2.z double 0.0001 run scoreboard players get #hz sk
function rlk:player/sk/b2/mv with storage rlk:skill b2
