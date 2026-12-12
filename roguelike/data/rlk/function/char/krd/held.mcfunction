# round Z (레인 ZC; krd/late 에서). 아바타가 태우는 점이 선 키가 아니다(연출 카메라의 가림막 mboss/cam/veil_in 이 줄였거나, 마네킹 캐릭터의 닷지로
# 웅크림): 표시를 내려서, 탔을 자리(발 + 1.8칸)에 둔다(회전 없는 tp 는 각자의 yaw 를 그대로 둔다). char/motion/ride/held 와 같은 처리.
execute if score #krdOn tmp matches 1 as @e[type=minecraft:block_display,tag=rlk_krd] run ride @s dismount
execute at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run tp @e[type=minecraft:block_display,tag=rlk_krd] ~ ~1.8 ~
