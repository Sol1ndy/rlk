# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 라이덴의 효과의 시계: 하나라도 있는 동안 틱의 끝에 한 번. 세계가 멈춘 틱에는 쉰다
execute unless entity @e[tag=rlk_rd_fx,limit=1] run return 0
# 퍼펙트로 막힌 타의 궤적은 그 틱에 거두고, 이어 나올 조각도 일곱 틱 동안 펴지 않는다(다음 타의 첫 조각은 여덟 틱 뒤에나 불린다): 접점의 빛(화면 효과 parry)이 옅은 막을 단단한 것처럼 비추어 주황빛 종이 띠가 된다
execute if score #btK cb matches 1 if score #btA cb matches ..7 run kill @e[type=minecraft:text_display,tag=rlk_rd_tr]
execute if score #btHold cb matches 1 run return run schedule function rlk:boss/raiden/fx/e/world 1t replace
scoreboard players remove @e[tag=rlk_rd_fx] rdm 1
kill @e[tag=rlk_rd_fx,scores={rdm=..0}]
# 나오지 못한 궤적(그 사이에 패턴이 끊겼다)
kill @e[type=minecraft:text_display,tag=rlk_rd_tr,scores={rdm=12..55}]
# 조각의 걸음
execute if entity @e[tag=rlk_rd_fx,tag=!rlk_rd_tr,limit=1] run function rlk:boss/raiden/fx/e/fly
schedule function rlk:boss/raiden/fx/e/world 1t replace
