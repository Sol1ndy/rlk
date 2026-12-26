# 2.4칸까지 곧게 내딛는 걸음(@s = 몸): core/go/pace 와 같은 셈
scoreboard players operation #v rdm = #d rdm
scoreboard players remove #v rdm 240
scoreboard players operation #v rdm /= #left rdm
scoreboard players operation #v rdm += #dv rdm
execute if score #v rdm matches 46.. run scoreboard players set #v rdm 45
execute if score #v rdm matches ..0 run return 0
scoreboard players operation #dpr rdm -= #v rdm
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/raiden/core/go/mv
