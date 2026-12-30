# 이 타에 함께 막을 수 있는가(@s = 라이덴의 몸, 타의 12틱 앞): #alG, 그녀가 설 자리는 TO. 이 패턴 동안 사라져 있거나, 베고 있거나, 오른쪽에 설 수 없을 때만 못 막는다
scoreboard players set #alG rdm 0
# 봉인이 풀리기 전에는 그녀가 없다
execute if score #alSt rdm matches 0 run return 0
execute if score #alW rdm matches 1.. run return 0
execute if score #alSt rdm matches 4 run return 0
execute if score #alSt rdm matches 8.. run return 0
execute if score #alSt rdm matches 1..3 unless score #alSt rdm matches 2 if score #alS rdm matches 1 if score #alL rdm matches 0 at @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] positioned ^2.2 ^ ^1 if entity @e[tag=rlk_body,limit=1,distance=..1.1] run return run function rlk:boss/raiden/ally/ask_here
execute unless function rlk:boss/raiden/ally/seen run return 0
execute unless score #alSt rdm matches 5..6 at @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..2.6] run return run function rlk:boss/raiden/ally/ask_run
function rlk:boss/raiden/ally/flash
execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run function rlk:boss/scarlet/rig/play/al_stand
function rlk:boss/raiden/ally/ask_ok
