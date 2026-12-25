# @s = 디스플레이(#sD cb 1 이상). 목표까지 남은 세계 틱 #sR cb(0 = 다 왔다)와 끝나는 때의 도장 #sE cb 를 구한다. 도장은 PortalCooldown 에 산다(디스플레이의
# 틱은 이 값을 건드리지 않고 클라이언트로 보내지도 않는다): 두 틱 이상 걸리는 움직임은 쓰는 쪽(생성기)이 "제 시계로 끝나는 때"를 같이 적고, 여기서
# 길이를 바꾼 것은 여기서 다시 적는다
execute if entity @s[type=minecraft:item_display,tag=rlk_hr_fx] run return run function rlk:player/def/beat/st/card
execute if entity @s[type=minecraft:item_display,tag=rlk_hr_fxa] run return run function rlk:player/def/beat/st/prop
# 제 시계 #sC: 리그의 부품과 칼의 빛 = 클립의 틱(hrRigT) · 글자 카드 = 키트의 나이 · 예고의 빛 = 나이 cb
scoreboard players operation #sC cb = #btT cb
execute if entity @s[tag=rlk_hr_gl] run scoreboard players operation #sC cb = #now hrFx
execute if entity @s[tag=rlk_hr_gl] run scoreboard players operation #sC cb -= @s hrFxS
execute if entity @s[tag=rlk_cb_w] run scoreboard players operation #sC cb = @s cb
# 길이 1 = 이번 세계 틱의 한 걸음
execute if score #sD cb matches 1 run scoreboard players set #sR cb 1
execute if score #sD cb matches 2.. store result score #sR cb run data get storage rlk:bt e.PortalCooldown
# (예고의 빛이 사라지는 움직임: 도장 1000 = 카드의 끝 cbE)
execute if score #sD cb matches 2.. if score #sR cb matches 1000.. if entity @s[tag=rlk_cb_w] run scoreboard players operation #sR cb = @s cbE
execute if score #sD cb matches 2.. run scoreboard players operation #sR cb -= #sC cb
execute if score #sR cb > #sD cb run scoreboard players operation #sR cb = #sD cb
execute if score #sR cb matches ..-1 run scoreboard players set #sR cb 0
scoreboard players operation #sE cb = #sC cb
scoreboard players operation #sE cb += #sR cb
