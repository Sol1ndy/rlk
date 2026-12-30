# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 라이덴의 제 소용돌이(반지름 0.5칸): 제 세 손이 창을 넣는 자리에 vortex 대신 부른다. {t} 와 태그는 vortex 와 같다
$scoreboard players set #rdfN tmp $(t)
scoreboard players remove #rdfN tmp 5
execute store result storage rlk:rdm fx.a int 0.5 run scoreboard players get #rdfN tmp
execute store result score #rdfA tmp run data get storage rlk:rdm fx.a
scoreboard players operation #rdfN tmp -= #rdfA tmp
execute store result storage rlk:rdm fx.b int 1 run scoreboard players get #rdfN tmp
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..1 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/p3/vortex_own_0 with storage rlk:rdm fx
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/p3/vortex_own_1 with storage rlk:rdm fx
