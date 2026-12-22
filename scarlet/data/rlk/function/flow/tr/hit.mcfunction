# 타격 (@s = 검객, at @s; 20틱째). 몸이 4칸 안이면 맞힘. 퍼펙트 닷지 창이 열려 있으면(#dgOpen cb) 7칸 안이어도: 닷지로 몸이 빠져나간 퍼펙트
# 닷지도 판정되게(보스의 mboss/near_all 과 같은 뜻). 아니면 헛침. 그 뒤 쉼.
scoreboard players set @s flTk -30
execute if entity @s[tag=rlk_fl_el] run scoreboard players set @s flTk -24
execute rotated ~ 0 positioned ^ ^1.1 ^1.3 run particle minecraft:sweep_attack ~ ~ ~ 0 0 0 0 1 force @a[tag=player]
playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 0.8 0.85
scoreboard players set #flHt fl 0
execute if entity @e[tag=rlk_body,distance=..4,limit=1] run scoreboard players set #flHt fl 1
execute if score #flHt fl matches 0 if score #dgOpen cb matches 1 if entity @e[tag=rlk_body,distance=..7,limit=1] run scoreboard players set #flHt fl 1
execute if score #flHt fl matches 1 run function rlk:flow/tr/land
