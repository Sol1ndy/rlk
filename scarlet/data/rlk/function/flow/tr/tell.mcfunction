# 겨눔의 조용한 예고 (@s = 검객, at @s): 낮은 갑옷 소리 한 번(첫 틱) · 칼 둘레의 작은 빛
execute if score @s flTk matches 1 run playsound minecraft:item.armor.equip_iron hostile @a[tag=player] ~ ~ ~ 0.7 0.7
execute rotated ~ 0 positioned ^-0.35 ^1.3 ^0.5 run particle minecraft:crit ~ ~ ~ 0.1 0.25 0.1 0.05 4 force @a[tag=player]
