# 겨눔과 자리를 잠근 틱(@s = 몸): 미끄러지던 빠르기를 넘지 않는다. 서 있었으면 그대로 선다
execute if score #gv rdm matches 0 run return 0
scoreboard players set #cap rdm 0
scoreboard players set #t3 rdm 0
execute if score #gv rdm matches 1.. run scoreboard players operation #cap rdm = #gv rdm
execute if score #gv rdm matches ..-1 run scoreboard players operation #t3 rdm = #gv rdm
function rlk:boss/raiden/p2/glide/want
