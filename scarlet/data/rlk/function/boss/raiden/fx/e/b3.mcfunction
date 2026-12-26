# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 조각: 3틱 동안 다음 모습으로
scoreboard players operation #rdfE tmp = #rdfC tmp
scoreboard players add #rdfE tmp 3
execute store result entity @s PortalCooldown int 1 run scoreboard players get #rdfE tmp
data modify entity @s {} merge from entity @s data.b
