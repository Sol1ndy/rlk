# Test 41: 강제 넉다운(버스트 스킬의 것). 39 와 달리 다시 넘어지지 않는 틱(#kdRe)을 그대로 둔 채 넘어뜨리고, 넉다운 중에도 듣는다.
execute if score #mbSt mb matches 0 run function rlk:boss/scarlet/core/intro/done
execute if entity @s[tag=rlk_mb_inv] run return 0
execute if score @s grgT matches 1.. run return 0
scoreboard players set #skc hr 1
scoreboard players set #skd hr 2
