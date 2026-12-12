# round Z (레인 ZC; cat_spawn 과, 조각이 내려져 있는 틱의 cat_tick 에서): 운반체가 없으면 만들고, 조각을 모두 태운다(이미 탄 것은 조용히 실패)
execute unless entity @e[type=minecraft:item_display,tag=rlk_nfcat_r,limit=1] at @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run summon minecraft:item_display ~ ~1.8 ~ {Tags:["rlk_nfcat_r"],teleport_duration:2}
execute as @e[type=minecraft:block_display,tag=rlk_nfcat] run ride @s mount @e[type=minecraft:item_display,tag=rlk_nfcat_r,limit=1]
