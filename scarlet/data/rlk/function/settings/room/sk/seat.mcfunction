# 스킬 설명에서 플레이어를 붙든다 (@s = 플레이어; settings/room/seat). player/death/seat 와 같은 받침이고, 자리만 틱마다 다르다. 이 방의 화면은 정해진 눈에서 그리므로(rlk room.glsl) 카메라의
# 진짜 자리는 보이지 않는다: 그 자리로 셰이더에 무대의 모습을 알린다(rlk show.glsl). 클라이언트가 틱 사이를 이어 주므로 그대로 부드럽게 움직인다. 눈의 자리에서
#   남쪽으로 0.06(베타) · 0.26(버스트) + 0.05 × 아바타가 나아간 칸, 동쪽으로 0.36 × 장막, 아래로 0.25 × 아바타가 떠오른 칸
# (셋 다 방벽으로 둘러싸인 한 칸 안이다. 위로는 가지 않는다: 머리가 방벽에 들어가면 숨이 막힌다)
execute store result score #wkM tmp run data get entity @e[tag=rlk_av,limit=1] Pos[0] 1000
scoreboard players set #wkWy tmp 121500
scoreboard players operation #wkWy tmp -= #wkM tmp
scoreboard players set #wkM tmp 788
scoreboard players operation #wkWy tmp *= #wkM tmp
execute store result score #wkM tmp run data get entity @e[tag=rlk_av,limit=1] Pos[2] 1000
scoreboard players set #wkN2 tmp 14600
scoreboard players operation #wkN2 tmp -= #wkM tmp
scoreboard players set #wkM tmp 616
scoreboard players operation #wkN2 tmp *= #wkM tmp
scoreboard players operation #wkWy tmp += #wkN2 tmp
scoreboard players operation #wkWy tmp /= #1000 tmp
execute unless score #wkWy tmp matches 0.. run scoreboard players set #wkWy tmp 0
execute if score #wkWy tmp matches 3201.. run scoreboard players set #wkWy tmp 3200
execute store result score #wkUp tmp run data get entity @e[tag=rlk_av,limit=1] Pos[1] 1000
scoreboard players remove #wkUp tmp 196000
execute unless score #wkUp tmp matches 0.. run scoreboard players set #wkUp tmp 0
# 받침은 클라이언트에서 아바타보다 한 틱쯤 늦게 따라온다: 그 한 틱만큼 앞질러 둔다(#wkO = 앞 틱의 높이)
scoreboard players operation #wkN2 tmp = #wkUp tmp
scoreboard players operation #wkUp tmp += #wkUp tmp
scoreboard players operation #wkUp tmp -= #wkO tmp
scoreboard players operation #wkO tmp = #wkN2 tmp
# 클립이 몸을 띄운 높이(오른 다리의 관절: 서 있으면 -1.038)도 열에 일곱만큼 떠오른 것으로 친다: 제자리에서 뛰어올라도 머리가 위의 글까지 가지 않고, 뛰어오른 것은 보인다. 자세는 바로 보이므로
# 두 틱을 앞지른다(#wkL = 앞 틱의 것). 템페스트는 두 칸 반 위에서 다시 나타난다(58틱): 몸이 사라져 있는 동안(28틱부터) 천천히 그 높이까지 올라가 있는다
scoreboard players set #wkM tmp -1000
execute as 524c4b50-4d52-4947-8000-000000000006 store result score #wkM tmp run data get entity @s transformation.translation[1] 1000
scoreboard players add #wkM tmp 1000
execute if score #id sk matches 8 if score #t sk matches 28..57 run function rlk:settings/room/sk/seat_up
execute unless score #wkM tmp matches 0.. run scoreboard players set #wkM tmp 0
scoreboard players operation #wkN2 tmp = #wkM tmp
scoreboard players operation #wkN2 tmp -= #wkL tmp
scoreboard players operation #wkL tmp = #wkM tmp
scoreboard players operation #wkN2 tmp *= #2 tmp
scoreboard players operation #wkM tmp += #wkN2 tmp
execute unless score #wkM tmp matches 0.. run scoreboard players set #wkM tmp 0
scoreboard players set #wkN2 tmp 7
scoreboard players operation #wkM tmp *= #wkN2 tmp
scoreboard players operation #wkM tmp /= #10 tmp
scoreboard players operation #wkUp tmp += #wkM tmp
execute unless score #wkUp tmp matches 0.. run scoreboard players set #wkUp tmp 0
execute if score #wkUp tmp matches 5201.. run scoreboard players set #wkUp tmp 5200
# 칸 × 100000
scoreboard players set #wkM tmp 12050000
execute if score #wkV tmp matches 1 run scoreboard players set #wkM tmp 12086000
execute store result storage rlk:skin k.x double 0.00001 run scoreboard players get #wkM tmp
scoreboard players set #wkM tmp 25
scoreboard players operation #wkUp tmp *= #wkM tmp
scoreboard players set #wkM tmp 19655625
scoreboard players operation #wkM tmp -= #wkUp tmp
execute store result storage rlk:skin k.y double 0.00001 run scoreboard players get #wkM tmp
scoreboard players remove #wkM tmp 1562
execute store result storage rlk:skin k.s double 0.00001 run scoreboard players get #wkM tmp
scoreboard players set #wkM tmp 5
scoreboard players operation #wkM tmp *= #wkWy tmp
scoreboard players add #wkM tmp 356000
execute if score #wkKd tmp matches 1 run scoreboard players add #wkM tmp 20000
execute store result storage rlk:skin k.z double 0.00001 run scoreboard players get #wkM tmp
execute in minecraft:overworld run function rlk:settings/room/sk/seat_at with storage rlk:skin k
execute if score #dthAb tmp matches 1.. run title @s actionbar ""
execute if score #dthAb tmp matches 1.. run scoreboard players remove #dthAb tmp 1
scoreboard players set #dthSt tmp 0
execute on vehicle if entity @s[tag=rlk_dth_seat] run scoreboard players set #dthSt tmp 1
execute if score #dthSt tmp matches 1 run return 0
# 웅크리면 바닐라가 매 틱 내린다: 웅크린 동안은 눈높이가 같은 자리에 매 틱 둔다
execute if score #kN view matches 1 in minecraft:overworld run return run function rlk:settings/room/sk/seat_no with storage rlk:skin k
ride @s dismount
ride @s mount @e[type=minecraft:item_display,tag=rlk_dth_seat,limit=1]
scoreboard players set #dthAb tmp 2
