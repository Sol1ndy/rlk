# 잔향 표시 (@s = 플레이어): 숄더뷰(아바타가 있을 때)만. 카메라 기준 왼쪽, 위에서 아래로 나갈 순서대로
# round Z (레인 ZC): 마름모는 아바타에 탄다(char/krd/on: 자리 = 발 + 1.8칸, 옛 자리 ^0.75 ^높이 ^-0.05 는 translation 에). 여기서는 yaw 만 카메라에 맞춘다
execute if entity @s[tag=rlk_body] run return run kill @e[tag=rlk_rnec]
execute unless entity @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run return run kill @e[tag=rlk_rnec]
scoreboard players operation #k tmp = @s rnE3
scoreboard players operation #k tmp *= #st10 tmp
scoreboard players operation #k tmp += @s rnE2
scoreboard players operation #k tmp *= #st10 tmp
scoreboard players operation #k tmp += @s rnE1
execute unless score #k tmp = @s rnEcK run function rlk:char/ronova/ec_build
execute unless score @s rnEn matches 1.. run return 0
execute rotated as @s rotated ~ 0 as @e[type=minecraft:block_display,tag=rlk_rnec] run rotate @s ~ 0
schedule function rlk:char/krd/late 1t
