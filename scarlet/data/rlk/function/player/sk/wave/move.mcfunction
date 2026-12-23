# 검기 하나의 한 틱 (@s = 표식, at @s): 0.8칸씩 두 걸음, 걸음마다 판정. 벽 · 홍련의 몸 · 12틱에서 끝난다
scoreboard players remove @s skL 1
scoreboard players set #wvE sk 0
function rlk:player/sk/wave/sub
execute if score #wvE sk matches 0 at @s run function rlk:player/sk/wave/sub
execute if score @s skL matches ..0 run scoreboard players set #wvE sk 1
execute if score #wvE sk matches 1 at @s run return run function rlk:player/sk/wave/end
execute at @s run function rlk:player/sk/fx/wv_mv
