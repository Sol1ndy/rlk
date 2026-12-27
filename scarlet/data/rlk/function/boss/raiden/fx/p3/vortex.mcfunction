# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 작은 소용돌이: 문의 소용돌이와 같은 그림, 반지름 0.8칸. 부른 자리에서 보는 쪽을 향해 선다(팔이 나올 쪽을 보고 부른다). 4틱에 열리고, {t} 틱(6보다 크게) 뒤에 4틱에 걸쳐 닫힌다. 태그 rlk_rd_vx: 두 장 모두 가운데에 서 있어서, 있던 자리에서 distance=..0.2 로 찾아 tp 하면 함께 미끄러진다
$scoreboard players set #rdfN tmp $(t)
scoreboard players remove #rdfN tmp 5
execute store result storage rlk:rdm fx.a int 0.5 run scoreboard players get #rdfN tmp
execute store result score #rdfA tmp run data get storage rlk:rdm fx.a
scoreboard players operation #rdfN tmp -= #rdfA tmp
execute store result storage rlk:rdm fx.b int 1 run scoreboard players get #rdfN tmp
scoreboard players add #rdfV tmp 1
execute unless score #rdfV tmp matches 0..1 run scoreboard players set #rdfV tmp 0
execute if score #rdfV tmp matches 0 run function rlk:boss/raiden/fx/e/p3/vortex_0 with storage rlk:rdm fx
execute if score #rdfV tmp matches 1 run function rlk:boss/raiden/fx/e/p3/vortex_1 with storage rlk:rdm fx
