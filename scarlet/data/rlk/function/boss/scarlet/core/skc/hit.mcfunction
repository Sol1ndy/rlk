# 스킬의 타격(on_hit): 끊기(#skc)와 넉다운(#skd)을 이 틱의 core/fight 에 맡긴다. combat/apply 한가운데이므로 점수만 세운다. 한 틱에 두 번
# 맞으면 센 쪽이 남는다(강제 넉다운 2 뒤의 1 이 2 를 덮지 않게). core/hit_rec 을 거치지 않으므로 세 번 찌르는 스킬이 반격을 부르지 않는다.
scoreboard players set #skc hr 1
execute if score #skDown tmp matches 1.. unless score #skd hr >= #skDown tmp run scoreboard players operation #skd hr = #skDown tmp
