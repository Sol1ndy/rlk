# 누르고 있는 틱: 세어서 보낸다. 다 찼으면 1
scoreboard players add #spC sk 1
execute if score #spC sk matches 20.. run return run function rlk:view/skip/full
scoreboard players operation #spB sk = #spC sk
function rlk:view/skip/paint
return 0
