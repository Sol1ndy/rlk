# 겨눔의 조용한 예고 (@s = 베는 적, at @s): 낮은 갑옷 소리 한 번(첫 틱) · 오른어깨 위의 작은 빛
execute if score @s flTk matches 1 run playsound minecraft:item.armor.equip_iron hostile @a[tag=player] ~ ~ ~ 0.7 0.7
execute rotated ~ 0 positioned ^-0.45 ^2 ^0.3 run particle minecraft:crit ~ ~ ~ 0.12 0.12 0.12 0.05 5 force @a[tag=player]
