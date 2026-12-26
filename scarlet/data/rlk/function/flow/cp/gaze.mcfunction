# 말하면서 플레이어를 본다 (@s = 표식, at @s; flow/cp/live): 걷든 서 있든 머리 · 얼굴 · 삿갓 · 끈만 발밑의 축으로 돌린다(그 넷의 관절은 축 위에 있다). 60도까지, 한 틱에 남은 각의 4분의 1씩. 말이 끝나면 되돌아온다
# #cpR fl 돌린 각(도 × 10). 플레이어가 있는 쪽은 표식 rlk_cp_to 의 방향에 잠깐 적어 읽는다(그 방향은 다른 데서 쓰지 않는다)
scoreboard players set #cpRt fl 0
execute if score #lsT fl matches 1.. facing entity @e[tag=rlk_body,limit=1] feet run rotate @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] ~ 0
execute if score #lsT fl matches 1.. store result score #cpRt fl run data get entity @e[type=minecraft:marker,tag=rlk_cp_to,limit=1] Rotation[0] 10
execute if score #lsT fl matches 1.. store result score #cpRb fl run data get entity @s Rotation[0] 10
execute if score #lsT fl matches 1.. run scoreboard players operation #cpRt fl -= #cpRb fl
execute if score #cpRt fl matches 1801.. run scoreboard players remove #cpRt fl 3600
execute if score #cpRt fl matches ..-1801 run scoreboard players add #cpRt fl 3600
# 거의 등 뒤면 이미 돌린 쪽 그대로(좌우로 휙 넘어가지 않게)
execute if score #cpRt fl matches 1500.. if score #cpR fl matches ..-1 run scoreboard players set #cpRt fl -600
execute if score #cpRt fl matches ..-1500 if score #cpR fl matches 1.. run scoreboard players set #cpRt fl 600
execute if score #cpRt fl matches 601.. run scoreboard players set #cpRt fl 600
execute if score #cpRt fl matches ..-601 run scoreboard players set #cpRt fl -600
# 남은 각의 4분의 1. 2도 안이면 다 돌린 것이다
scoreboard players operation #cpRb fl = #cpRt fl
scoreboard players operation #cpRb fl -= #cpR fl
execute if score #cpRb fl matches -20..20 run scoreboard players operation #cpR fl = #cpRt fl
execute if score #cpRb fl matches -20..20 run scoreboard players set #cpRb fl 0
scoreboard players set #cpRt fl 4
scoreboard players operation #cpRb fl /= #cpRt fl
scoreboard players operation #cpR fl += #cpRb fl
execute store result storage rlk:flow lc.d double 0.1 run scoreboard players get #cpR fl
function rlk:flow/cp/head with storage rlk:flow lc
