execute as @e[tag=rlk_lobj,distance=..1.0,limit=1,sort=nearest] run return run tag @s add rlk_lhover
# round Z (레인 ZE): 4.5칸 안에 오브젝트가 없으면 다음 9걸음(3.15칸)은 어느 것도 1칸 안에 둘 수 없다 → 10걸음을 한 번에 건너뛴다(같은 결과, lobby/obj/aim_skip)
execute unless entity @e[tag=rlk_lobj,distance=..4.5,limit=1] run return run function rlk:lobby/obj/aim_skip
scoreboard players add #lray lob 1
execute if score #lray lob matches 50.. run return 0
execute positioned ^ ^ ^0.35 run function rlk:lobby/obj/aim_step
