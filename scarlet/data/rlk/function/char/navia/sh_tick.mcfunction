# 결정 파편 표시 (@s = 플레이어): 숄더뷰(아바타가 있을 때)만. 아바타 옆, 카메라 기준 왼쪽
# round Z (레인 ZC): 조각은 아바타에 탄다(char/krd/on: 자리 = 발 + 1.8칸, 옛 자리 ^0.45 ^높이 ^-0.05 는 translation 에). 매 틱의 tp 는 걷는 몸보다
# 한 틱 늦었다. 여기서는 yaw 만 카메라에 맞춘다(rotate 는 내리지 않는다). 연출 잠금 · 웅크림은 char/krd/late 가 본다.
execute if entity @s[tag=rlk_body] run return run function rlk:char/navia/sh_clear
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run function rlk:char/navia/sh_clear
execute unless score @s nvS = @s nvShK run function rlk:char/navia/sh_build
execute unless score @s nvS matches 1.. run return 0
execute rotated as @s rotated ~ 0 as @e[type=minecraft:block_display,tag=rlk_nvsh] run rotate @s ~ 0
schedule function rlk:char/krd/late 1t
# 길어진 조각(4개 이상): 반짝이(조각의 옛 자리 = 아바타 기준 카메라 왼쪽 0.45칸; 칸마다 조각 둘 → 두 번)
execute store result score #t1 tmp run time query gametime
scoreboard players operation #t1 tmp %= #st4 tmp
execute unless score #t1 tmp matches 0 run return 0
execute if score @s nvS matches 4.. as @e[type=minecraft:block_display,tag=rlk_nvsh,scores={nvShI=0}] at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^0.45 ^1.68 ^-0.05 run particle minecraft:wax_on ~ ~ ~ 0.12 0.03 0.03 0 1
execute if score @s nvS matches 5.. as @e[type=minecraft:block_display,tag=rlk_nvsh,scores={nvShI=1}] at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^0.45 ^1.45 ^-0.05 run particle minecraft:wax_on ~ ~ ~ 0.12 0.03 0.03 0 1
execute if score @s nvS matches 6.. as @e[type=minecraft:block_display,tag=rlk_nvsh,scores={nvShI=2}] at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^0.45 ^1.22 ^-0.05 run particle minecraft:wax_on ~ ~ ~ 0.12 0.03 0.03 0 1
