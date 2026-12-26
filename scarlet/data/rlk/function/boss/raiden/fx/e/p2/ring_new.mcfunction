# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 새 고리. data.w = 떠난 패턴의 틱
tp @s ~ ~ ~ ~ ~
scoreboard players set @s rdm 60
execute store result entity @s data.w int 1 run scoreboard players get #pt rdm
tag @s remove rlk_rd_frn
