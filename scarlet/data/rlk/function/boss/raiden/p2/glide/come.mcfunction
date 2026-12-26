# 멀면 다가서기만 한다(@s = 몸). 서 있고 0 ~ 4.8칸이면 재지도 않는다
execute if score #gv rdm matches 0 at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=..4.8,limit=1] run return 0
scoreboard players set #cap rdm 60
scoreboard players set #t3 rdm 0
function rlk:boss/raiden/p2/glide/want
