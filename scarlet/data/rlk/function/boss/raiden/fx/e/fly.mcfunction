# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 물과 불티의 이번 걸음. #rdfC = 라이덴의 클립의 틱(끝나는 때의 도장)
scoreboard players set #rdfC tmp 0
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation #rdfC tmp = @s rdRigT
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_drop,scores={rdm=8}] run function rlk:boss/raiden/fx/e/a2
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_drop,scores={rdm=6}] run function rlk:boss/raiden/fx/e/b2
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_drop,scores={rdm=4}] run function rlk:boss/raiden/fx/e/c2
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_drop,scores={rdm=2}] run function rlk:boss/raiden/fx/e/d2
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_hot,scores={rdm=6}] run function rlk:boss/raiden/fx/e/a1
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_hot,scores={rdm=5}] run function rlk:boss/raiden/fx/e/b2
execute as @e[type=minecraft:item_display,tag=rlk_rd_f_hot,scores={rdm=3}] run function rlk:boss/raiden/fx/e/c3
execute as @e[type=minecraft:text_display,tag=rlk_rd_f_jet,scores={rdm=8}] run function rlk:boss/raiden/fx/e/a2
execute as @e[type=minecraft:text_display,tag=rlk_rd_f_jet,scores={rdm=6}] run function rlk:boss/raiden/fx/e/b3
execute as @e[type=minecraft:text_display,tag=rlk_rd_f_jet,scores={rdm=3}] run function rlk:boss/raiden/fx/e/c3
execute as @e[type=minecraft:text_display,tag=rlk_rd_f_flat,scores={rdm=14}] run function rlk:boss/raiden/fx/e/a5
execute as @e[type=minecraft:text_display,tag=rlk_rd_f_flat,scores={rdm=9}] run function rlk:boss/raiden/fx/e/b9
