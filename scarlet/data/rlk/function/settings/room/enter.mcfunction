# 흰 방으로 (@s = 플레이어, at @s; 화면은 다 하얗다). 방은 사망 공간의 그 상자다(player/death/room_build: 눈 120.5 196.62 3.5). 안감과 놓인 것만 다르다
# 그새 싸움이 시작되었거나 방의 청크가 읽혀 있지 않으면 그만둔다
function rlk:settings/may
execute unless score #wdMay tmp matches 1 run return run function rlk:settings/room/finish
execute in minecraft:overworld unless loaded 120 195 3 run return run function rlk:settings/room/finish
# (방벽은 누르고 있기를 읽는 데도 쓴다: 발밑 하나가 멀쩡해도 둘레가 비어 있을 수 있으니 늘 다시 놓는다)
function rlk:player/death/room_build
# 돌아올 자리(y 는 만분의 일까지: player/death/enter 와 같은 까닭)와 보던 쪽, 그 청크는 방에 있는 동안 고정(flow/fc_tick 은 dthP 1.. 이면 풀지 않는다)
execute store result storage rlk:skin ret.x double 0.001 run data get entity @e[tag=rlk_body,limit=1] Pos[0] 1000
execute store result storage rlk:skin ret.y double 0.0001 run data get entity @e[tag=rlk_body,limit=1] Pos[1] 10000
execute store result storage rlk:skin ret.z double 0.001 run data get entity @e[tag=rlk_body,limit=1] Pos[2] 1000
execute store result storage rlk:skin ret.yaw float 0.01 run data get entity @s Rotation[0] 100
execute store result storage rlk:skin ret.pitch float 0.01 run data get entity @s Rotation[1] 100
function rlk:flow/fc_set with storage rlk:skin ret
# 모험 모드로: 크리에이티브는 누르면 방벽을 부수고, 서바이벌도 되지만 하나로 맞춘다. 나갈 때 되돌린다(clean)
tag @s[gamemode=creative] add rlk_wd_gc
tag @s[gamemode=survival] add rlk_wd_gs
gamemode adventure @s
scoreboard players set @s dead 1
scoreboard players set @s dthP 6
scoreboard players set @s dthT 0
function rlk:view/post/clear
# F5 의 받침에서 내려 방의 받침으로. 아바타는 눈의 뒤에 세워 둔다(보이지 않는 마네킹; 몸이 아니다)
function rlk:player/death/unseat
execute in minecraft:overworld run tp @s 120.5 196.55625 3.5 0 0
execute as @e[tag=rlk_av,limit=1] in minecraft:overworld run tp @s 120.5 196.0 1.7 0 0
execute as @e[tag=rlk_av,limit=1] run data merge entity @s {NoGravity:1b,Invulnerable:1b,Motion:[0.0d,0.0d,0.0d]}
tag @e[tag=rlk_av] remove rlk_body
execute in minecraft:overworld run tp @e[tag=rlk_aim] 120.5 196.0 7.8
# 스킬 설명: 아바타는 상자 뒤의 무대에 서서 몸으로 남고, 보이는 동안 바뀌는 점수를 적어 둔다
execute if score #wdM tmp matches 2 run function rlk:settings/room/sk/on
# 방의 값: 가운데 = 지금 입은 스킨(나머지는 settings/room/ui_draw). #wdK = 시선 1도에 스킨이 도는 각도 × 10, #wdGap = 마지막 누르기 신호에서 지난 틱
scoreboard players operation #wdN tmp = #skin opt
scoreboard players set #wdK tmp 66
scoreboard players set #wdSt tmp 0
scoreboard players set #wdGap tmp 9
scoreboard players set #wdCk tmp 0
scoreboard players set #wdI tmp 0
scoreboard players set #wdHz tmp 0
scoreboard players set #wdHw tmp 0
scoreboard players set #wdHn tmp 0
scoreboard players set #wdHx tmp 0
scoreboard players set #wdHl tmp 0
scoreboard players set #wdHr tmp 0
function rlk:settings/room/arm
function rlk:settings/room/ui_draw
function rlk:settings/room/seat
function rlk:player/ptr/on
scoreboard players set @s hudHold 3
scoreboard players set @s vBig 3
function rlk:settings/room/white {in:0,stay:40,out:0}
