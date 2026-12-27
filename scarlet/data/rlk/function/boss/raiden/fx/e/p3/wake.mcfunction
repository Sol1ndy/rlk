# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 검기(그 자리와 방향): 두 틱에 한 번 양옆으로 물벽이 선다
scoreboard players add #rdfK tmp 1
execute unless score #rdfK tmp matches 0..1 run scoreboard players set #rdfK tmp 0
execute if score #rdfK tmp matches 0 positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/wake_go
