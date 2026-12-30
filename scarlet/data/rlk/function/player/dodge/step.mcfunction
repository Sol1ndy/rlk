# @s = 플레이어, at 몸 rotated ~ 0. 이번 틱의 속도 #dgSp(칸 × 1000)만큼 몸을 옮긴다: 서브스텝 4개로 나눠(하나 0.225칸 이하) 옮기고, 검사는
# 몸 앞면(중심+0.3칸). player/dash_move_tick(닷지의 걸음) · player/dodge/drift(공중에 뜬 동안의 느린 밀림)
# round X: 모든 동작이 몸의 규칙을 지키는 몸(rlk_bodyr: 홍련) 1.4칸 앞에서 멈춘다(player/dodge/body)
execute if entity @e[tag=rlk_bodyr,limit=1] unless score #dgSp tmp matches 0 at @e[tag=rlk_body,limit=1] if entity @e[tag=rlk_bodyr,distance=..3] run function rlk:player/dodge/body
execute if entity @e[tag=rlk_bodyr,tag=rlk_mb_mv,limit=1] unless score #dgSp tmp matches 0 at @e[tag=rlk_body,limit=1] unless entity @e[tag=rlk_bodyr,distance=..3] if entity @e[tag=rlk_bodyr,distance=..12] run function rlk:player/dodge/body
# 시계의 고리 안이면 그 가장자리에서 멈춘다(player/dodge/ring)
execute if entity @e[tag=rlk_rd_ring,limit=1] unless score #dgSp tmp matches 0 run function rlk:player/dodge/ring
scoreboard players operation #subx tmp = @s dashDX
scoreboard players operation #subx tmp *= #dgSp tmp
scoreboard players add #subx tmp 2000
scoreboard players operation #subx tmp /= #1000 tmp
scoreboard players operation #subx tmp /= #st4 tmp
scoreboard players operation #subz tmp = @s dashDZ
scoreboard players operation #subz tmp *= #dgSp tmp
scoreboard players add #subz tmp 2000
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
function rlk:player/shift/on
function rlk:player/dash_sub with storage rlk:dm
function rlk:player/dash_sub with storage rlk:dm
function rlk:player/dash_sub with storage rlk:dm
function rlk:player/dash_sub with storage rlk:dm
function rlk:player/shift/off
