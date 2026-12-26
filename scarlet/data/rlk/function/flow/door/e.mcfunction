# 장면 e (실행자 없음; flow/door/fight_wait). 이 싸움에 들어온 적이 있으면(#opE) 그 마지막 부분부터
scoreboard players set #opP fl 0
execute as @a[tag=player] run function rlk:char/motion/control/unlock
scoreboard players operation #stLand st = #opE fl
function rlk:story/go {s:"e"}
