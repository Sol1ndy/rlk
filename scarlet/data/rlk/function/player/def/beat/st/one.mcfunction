# @s = 세계 쪽 디스플레이 하나. #sD = 지금 적힌 보간 길이, #sT = teleport_duration, #sR = 움직임이 끝나기까지 남은 세계 틱, #sE = 그 끝의 도장
data modify storage rlk:bt e set from entity @s
execute store result score #sD cb run data get storage rlk:bt e.interpolation_duration
execute store result score #sT cb run data get storage rlk:bt e.teleport_duration
# 다음 세계 틱에 갈 걸음의 길이 #sU = 제 teleport_duration(처음 만질 때 btTp 에 적어 둔다) × #btG
execute unless score @s btTp matches 1.. if score #sT cb matches 1.. run scoreboard players operation @s btTp = #sT cb
scoreboard players set #sU cb 0
execute if score @s btTp matches 1.. run scoreboard players operation #sU cb = @s btTp
scoreboard players operation #sU cb *= #btG cb
# 홍련의 그림자는 자리만(그림자 세기를 바꾸면 보인다)
execute unless data storage rlk:bt e{shadow_radius:0f} run return run function rlk:player/def/beat/st/shadow
scoreboard players set #sR cb 0
scoreboard players set #sE cb 0
execute if score #sD cb matches 1.. run function rlk:player/def/beat/st/left
execute if entity @s[tag=rlk_hr_fx_out] run function rlk:player/def/beat/st/out
# 다 와서 서 있고 걸음의 길이도 그대로면 둔다
execute if score #sR cb matches ..0 if score #sU cb = #sT cb unless score #btSt cb matches 0 run return 0
# (길이 0 = 이번 틱에 바로 옮겨 놓은 것: 그대로 0. 다 온 것은 1 이상이면 아무 값이나 같다)
execute if score #sD cb matches 1.. if score #sR cb matches ..0 run scoreboard players set #sR cb 1
scoreboard players operation #sR cb *= #btF cb
execute store result storage rlk:bt w.interpolation_duration int 1 run scoreboard players get #sR cb
execute store result storage rlk:bt w.teleport_duration int 1 run scoreboard players get #sU cb
execute store result storage rlk:bt w.PortalCooldown int 1 run scoreboard players get #sE cb
data modify entity @s {} merge from storage rlk:bt w
tag @s add rlk_bt_st
