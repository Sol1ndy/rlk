# 맞아 날아가기 시작한다(@s = 몸; core/kd/start, 넉다운시키는 타가 균형을 깼으면 bal_on): 아바타와 그녀를 잇는 수평선을 따라 아바타 반대쪽으로
# 6칸. 반 칸씩 재어(core/dash/probe) 설 수 없는 자리의 앞에서 끝난다: 같은 틱에 짧은 길을 간다. 공중에서 끊겼으면 그 높이에서 떠난다(#skf 의
# 미끄러져 내려오는 길은 이것이 이어받는다). 그 뒤는 core/kd/path 가 틱마다.
scoreboard players set #skf hr 0
execute store result score #kdx0 hr run data get entity @s Pos[0] 1000
execute store result score #kdy0 hr run data get entity @s Pos[1] 1000
execute store result score #kdz0 hr run data get entity @s Pos[2] 1000
scoreboard players operation #kdx1 hr = #kdx0 hr
scoreboard players operation #kdz1 hr = #kdz0 hr
scoreboard players set #t hr 12
scoreboard players set #t2 hr 0
execute at @e[tag=rlk_body,limit=1] facing entity @s feet rotated ~ 0 positioned as @s run function rlk:boss/scarlet/core/dash/probe
execute if entity @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] store result score #kdx1 hr run data get entity @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] Pos[0] 1000
execute if entity @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] store result score #kdz1 hr run data get entity @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] Pos[2] 1000
kill @e[type=minecraft:marker,tag=rlk_hr_dp]
scoreboard players operation #kds hr = #t2 hr
scoreboard players set #kdm hr 1
function rlk:boss/scarlet/rig/play/kd_fly
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:14}
execute at @s run function rlk:boss/scarlet/fx/snd/thrown
