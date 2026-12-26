# 경기장의 가운데 표식에서: 몸을 부른다. 체력바는 등장이 끝날 때 나온다
function rlk:mboss/body
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s run function rlk:boss/raiden/core/setup
function rlk:mboss/bars_off
