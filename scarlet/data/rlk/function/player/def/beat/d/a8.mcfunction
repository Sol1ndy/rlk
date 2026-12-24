# 8틱: 느린 화면의 끝(이 틱부터 세계가 제 속도). 시야 되돌림
execute as @a[tag=player] run attribute @s minecraft:movement_speed modifier remove rlk:beat_fov
# 붉게 물든 홍련(player/def/fx/pd_foe)도 제 색으로
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] if score @s hrRigForm matches 7 run function rlk:boss/scarlet/rig/look/form/normal
