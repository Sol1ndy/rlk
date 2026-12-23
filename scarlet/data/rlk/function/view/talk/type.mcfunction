# 글자 한 단계
execute if data storage rlk:talk l.q[0].s run playsound minecraft:block.note_block.hat voice @s ~ ~ ~ 0.3 1 0
function rlk:view/talk/cut with storage rlk:talk l.q[0]
data remove storage rlk:talk l.q[0]
scoreboard players set #tkS sk 1
