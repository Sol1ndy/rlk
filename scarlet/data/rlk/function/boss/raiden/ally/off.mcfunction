# 그녀를 거둔다(부르는 이 없음, 여러 번 불러도 된다). 그녀의 리그는 다른 데서도 쓴다: 이 표식이 있을 때만 거둔다
scoreboard players set #alSt rdm 0
scoreboard players set #alG rdm 0
scoreboard players set #alS rdm 0
scoreboard players set #alR rdm 0
scoreboard players set #alW rdm 0
scoreboard players set #alL rdm 0
scoreboard players set #alC rdm 0
scoreboard players set #alH rdm 0
scoreboard players set #alD rdm 0
scoreboard players set #alP rdm 0
kill @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1]
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] run return 0
kill @e[type=minecraft:marker,tag=rlk_rd_al,limit=1]
function rlk:boss/scarlet/rig/kill
