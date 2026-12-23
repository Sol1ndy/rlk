# 일어섬 (@s = 플레이어): 다시 움직인다. 클립의 끝은 걷기 · 공격이 끊는다
scoreboard players set #kd sk 0
scoreboard players set #kdT sk 0
scoreboard players set #kdB sk 0
scoreboard players set #jBuf view 0
execute if score @s pmMoveLock matches 1 run function rlk:char/motion/control/unlock
