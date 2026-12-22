# @s = 플레이어, at @s rotated ~ 0. 닷지 이동 한 틱: 이번 틱의 속도 #dgSp(player/dodge/speed, 칸 × 1000)를 서브스텝 4개로 나눠 옮긴다
# (서브스텝 하나 0.125칸 이하). 검사는 몸 앞면(중심+0.3칸)
function rlk:player/dodge/speed
# round X: 모든 동작이 몸의 규칙을 지키는 몸(rlk_bodyr: 홍련) 1.4칸 앞에서 멈춘다(player/dodge/body)
execute if entity @e[tag=rlk_bodyr,limit=1] unless score #dgSp tmp matches 0 at @e[tag=rlk_body,limit=1] if entity @e[tag=rlk_bodyr,distance=..3] run function rlk:player/dodge/body
execute if entity @e[tag=rlk_bodyr,tag=rlk_mb_mv,limit=1] unless score #dgSp tmp matches 0 at @e[tag=rlk_body,limit=1] unless entity @e[tag=rlk_bodyr,distance=..3] if entity @e[tag=rlk_bodyr,distance=..12] run function rlk:player/dodge/body
scoreboard players operation #subx tmp = @s dashDX
scoreboard players operation #subx tmp *= #dgSp tmp
scoreboard players operation #subx tmp /= #1000 tmp
scoreboard players operation #subx tmp /= #st4 tmp
scoreboard players operation #subz tmp = @s dashDZ
scoreboard players operation #subz tmp *= #dgSp tmp
scoreboard players operation #subz tmp /= #1000 tmp
scoreboard players operation #subz tmp /= #st4 tmp
execute store result storage rlk:dm dx double 0.001 run scoreboard players get #subx tmp
execute store result storage rlk:dm dz double 0.001 run scoreboard players get #subz tmp
scoreboard players operation #chkx tmp = @s dashUX
scoreboard players operation #chkx tmp *= #st3 tmp
scoreboard players operation #chkx tmp += #subx tmp
scoreboard players operation #chkz tmp = @s dashUZ
scoreboard players operation #chkz tmp *= #st3 tmp
scoreboard players operation #chkz tmp += #subz tmp
execute store result storage rlk:dm cx double 0.001 run scoreboard players get #chkx tmp
execute store result storage rlk:dm cz double 0.001 run scoreboard players get #chkz tmp
# 낮은 블록(흙길 15/16 칸 등 #rlk:low_top) 위에서 시작하면 그 턱(1/16)만큼 먼저 올린다: 옆의 온전한 블록을 한 칸 단차로 보고 몸과 카메라가
# 한 칸 튀어 오르던 것(12-22c)
execute at @e[tag=rlk_body,limit=1] if block ~ ~ ~ #rlk:low_top run tp @e[tag=rlk_body,limit=1] ~ ~0.126 ~
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_sub with storage rlk:dm
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_sub with storage rlk:dm
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_sub with storage rlk:dm
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/dash_sub with storage rlk:dm
scoreboard players remove @s dashMoveT 1
# round W: 닷지 동안 웅크렸던 마네킹 아바타는 이동이 끝나는 틱에 선다(player/dodge/crouch)
execute if score @s dashMoveT matches 0 if score #dgCr cb matches 1 run function rlk:player/dodge/stand
# 아이템 닷지 이동 중 트리거
execute at @e[tag=rlk_body,limit=1] run particle minecraft:cloud ~ ~0.1 ~ 0.08 0.02 0.08 0.005 1
