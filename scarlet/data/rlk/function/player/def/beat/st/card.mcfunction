# @s = 홍련의 이펙트 카드(boss/scarlet/fx/e/*): 남은 틱을 카드의 점수로 센다(#now hrFx = 이번 세계 틱). 스러지는 움직임은 hrFxK 부터 hrFxD 까지,
# 커지는 움직임은 hrFxG 부터 hrG 의 길이만큼(날아가는 먼지는 스러지지 않고 끝까지 커진다)
execute if entity @s[tag=rlk_hr_fx_go] run return 0
scoreboard players operation #sR cb = @s hrFxD
scoreboard players operation #sR cb -= #now hrFx
execute if score #now hrFx >= @s hrFxK if score @s hrFxK < @s hrFxD unless entity @s[tag=rlk_hr_fx_out] run return 0
execute store result score #sR cb run data get storage rlk:bt e.item.components."minecraft:custom_data".hrG.interpolation_duration
scoreboard players operation #sR cb += @s hrFxG
scoreboard players operation #sR cb -= #now hrFx
execute if score #sR cb matches ..-1 run scoreboard players set #sR cb 0
