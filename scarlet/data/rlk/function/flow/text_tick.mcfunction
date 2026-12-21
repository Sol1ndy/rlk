# 흐름 글이 떠 있는 동안 아랫줄 안내 점수 ttlT 를 남은 틱으로(0 이 되는 틱에 view/ride_tick 이 남은 아랫줄을 지운다)
scoreboard players remove #flTx fl 1
execute as @a[tag=player] store result score @s ttlT run scoreboard players get #flTx fl
