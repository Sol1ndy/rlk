# 내딛는 걸음(@s = 몸)
scoreboard players set #cap rdm 34
scoreboard players set #to rdm 220
function rlk:boss/raiden/core/go/pace
scoreboard players operation #dp rdm -= #v rdm
execute at @s rotated as @s rotated ~ 0 run function rlk:boss/raiden/core/go/mv
