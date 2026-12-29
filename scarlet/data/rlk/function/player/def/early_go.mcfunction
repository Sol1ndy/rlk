# 기억한 F (@s = 플레이어, at @s; player/def/input, #parB cb 1): 쿨타임이 끝난 첫 틱에 받는다. 그 전에 타격이 왔거나(player/def/end) 닷지했으면(player/def/dodge_stamp) 이미 잊었다. 잠긴 동안(사망 · 연출 · 스킬)에는 받지 않고 잊는다(player/f_key 와 같다)
execute if score #now cb < @s parLk run return 0
scoreboard players set #parB cb 0
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
execute if score @s pmMoveLock matches 1 run return 0
function rlk:player/def/press
