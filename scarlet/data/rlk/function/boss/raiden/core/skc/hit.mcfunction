# 스킬에 맞았다(on_hit, @s = 몸): 끊기(#skc)와 넉다운(#skd)을 이 틱의 core/fight 에 맡긴다. 센 쪽이 남는다
scoreboard players set #skc rdm 1
execute if score #skDown tmp matches 1.. unless score #skd rdm >= #skDown tmp run scoreboard players operation #skd rdm = #skDown tmp
