# 너무 멀면 다가서고 너무 가까우면 물러난다(@s = 몸). 서 있고 3.6 ~ 4.8칸이면 재지도 않는다. 1틱 뒤에 서야 하는 틱: 더 느리게
execute if score #gv rdm matches 0 at @s positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=3.6..4.8,limit=1] run return 0
scoreboard players set #cap rdm 20
scoreboard players set #t3 rdm -20
function rlk:boss/raiden/p2/glide/want
