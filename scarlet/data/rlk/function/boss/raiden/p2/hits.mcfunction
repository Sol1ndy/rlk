# 이 틱에 맞았다(@s = 몸, #hitn = 맞은 수): 살이 아니라 쇠의 소리가 난다. 깎인 양은 북으로, 스킬이면 휘청인다
scoreboard players set #hitn rdm 0
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^1.5 ^1 run function rlk:boss/raiden/fx/p2/metal
execute at @s facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^1.5 ^1 run function rlk:boss/raiden/fx/snd/p2/metal
function rlk:boss/raiden/drum/chips
execute if score #skc rdm matches 1 run function rlk:boss/raiden/p2/skill
