# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 3페이즈의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다
execute unless entity @e[tag=rlk_rd_f3,limit=1] run return 0
# 퍼펙트로 막혀 세계가 멈추는 타의 궤적은 그 틱에 거둔다(e/world 와 같은 까닭). 이어 치는 동안의 퍼펙트 패링(#btSm 1)은 세계를 멈추지 않고 화면 효과도 없다: 그대로 둔다
execute if score #btK cb matches 1 if score #btA cb matches ..5 unless score #btSm cb matches 1 run kill @e[tag=rlk_rd_sw]
execute if score #btHold cb matches 1 run return run schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
# 글꼴로 그린 그림: 이 모습의 틱이 다한 것을 다음 모습으로(e/world 가 번개에 하는 일과 같다)
scoreboard players remove @e[type=minecraft:text_display,tag=rlk_rd_fg] rdm 1
execute as @e[type=minecraft:text_display,tag=rlk_rd_fg,scores={rdm=..0}] run function rlk:boss/raiden/fx/e/next
kill @e[type=minecraft:text_display,tag=rlk_rd_fg,scores={rdm=..0}]
# 던진 칼과 검기가 튀기는 물
execute as @e[type=minecraft:item_display,tag=rlk_rd_tb,limit=1] at @s run function rlk:boss/raiden/fx/e/p3/spray
execute as @e[type=minecraft:item_display,tag=rlk_rd_wv,limit=1] at @s run function rlk:boss/raiden/fx/e/p3/wake
# 빛기둥은 still 에서 꺼진다
execute if entity @e[type=minecraft:text_display,tag=rlk_rd_pl,limit=1] if score #pt rdm matches 56.. run function rlk:boss/raiden/fx/e/p3/still
# 별의 줄: v6 부터 밝다. 패턴이 바뀌었으면(#pt 가 첫 줄보다 이르다) 거둔다
execute if score #pt rdm matches 68.. as @e[type=minecraft:item_display,tag=rlk_rd_st,tag=!rlk_rd_sl] run function rlk:boss/raiden/fx/e/p3/lit
execute if score #pt rdm matches ..9 run kill @e[type=minecraft:item_display,tag=rlk_rd_st]
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
