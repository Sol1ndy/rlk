# 베타 스킬의 타격(on_hit): 끊기(#skc)와 넉다운(#skd)을 이 틱의 core/fight 에 맡긴다. combat/apply 한가운데이므로 점수만 세운다.
# core/hit_rec 을 거치지 않으므로 세 번 찌르는 스킬이 반격을 부르지 않는다.
scoreboard players set #skc hr 1
execute if score #skDown tmp matches 1 run scoreboard players set #skd hr 1
