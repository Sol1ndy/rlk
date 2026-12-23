# 치던 동작을 끊는다 (@s = 자리 표시 몹, at @s): 타격 시계를 쉼 20틱으로, 다른 좀비가 칠 차례를 바로 넘긴다(flow/tr/ch)
scoreboard players set @s flTk -20
execute if entity @s[tag=rlk_fl_ch] run scoreboard players set #flChT fl 0
function rlk:player/sk/fx/cancel
