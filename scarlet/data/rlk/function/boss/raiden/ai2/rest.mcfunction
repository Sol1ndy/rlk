# 패턴도 빈틈도 아닌 틱(@s = 몸): 순간이동해 오는 중이면 그 일을, 아니면 클립의 나머지(#stg)를 마저 보고, 쉼이 끝나면 다음 패턴으로 간다
execute if score #bk rdm matches 1.. run return run function rlk:boss/raiden/ai2/blink
execute if score #rec rdm matches 1.. run scoreboard players remove #rec rdm 1
execute if score #stg rdm matches 1.. run scoreboard players remove #stg rdm 1
execute if score #rec rdm matches 5 at @s rotated as @s rotated ~ 0 positioned ^0 ^4.09 ^-0.9 run function rlk:boss/raiden/fx/snd/p2/hum
execute if score #lock rdm matches 1 run return run function rlk:boss/raiden/ai2/still
execute if score #rec rdm matches ..0 run return run function rlk:boss/raiden/ai2/go
execute if score #stg rdm matches 1.. run return run function rlk:boss/raiden/p2/opn/on
function rlk:boss/raiden/ai2/walk
