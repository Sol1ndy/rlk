# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 시계의 소용돌이 하나가 열린다(열두 번, 점점 높게)
execute store result score #rdfH tmp run time query gametime
scoreboard players operation #rdfJ tmp = #rdfH tmp
scoreboard players operation #rdfJ tmp -= #rdfOt tmp
execute unless score #rdfJ tmp matches 0..40 run scoreboard players set #rdfOn tmp 0
scoreboard players operation #rdfOt tmp = #rdfH tmp
scoreboard players add #rdfOn tmp 1
execute if score #rdfOn tmp matches 13.. run scoreboard players set #rdfOn tmp 1
scoreboard players set #rdfJ tmp 42
scoreboard players operation #rdfJ tmp *= #rdfOn tmp
scoreboard players add #rdfJ tmp 850
execute store result storage rlk:rdm fx.p0 float 0.001 run scoreboard players get #rdfJ tmp
scoreboard players set #rdfJ tmp 40
scoreboard players operation #rdfJ tmp *= #rdfOn tmp
scoreboard players add #rdfJ tmp 800
execute store result storage rlk:rdm fx.p1 float 0.001 run scoreboard players get #rdfJ tmp
function rlk:boss/raiden/fx/e/p3/ring_open with storage rlk:rdm fx
