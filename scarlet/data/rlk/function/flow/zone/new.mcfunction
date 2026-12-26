# 새 자리 표시 몹 (@s = 몹, at @s; 소환한 틱): 세대, 체력(mob/hp_init 이 mhp0 을 씀)과 타격의 원피해(flow/zone/put 이 rlk:flow sp 에 적은 h · d), 번호, 타격 시계(첫 20틱 쉼), 몸 쪽을 봄
# (summon 은 회전을 물려받지 않음)
tag @s remove rlk_fl_new
scoreboard players operation @s flGn = #flGen fl
execute if entity @s[tag=rlk_fl_dm] run scoreboard players operation @s flGn = #flDg fl
execute if entity @s[tag=rlk_fl_dm] run scoreboard players set @s mhp0 200
execute if entity @s[tag=rlk_fl_ch] store result score @s mhp0 run data get storage rlk:flow sp.h
execute if entity @s[tag=rlk_fl_ch] store result score @s flDm run data get storage rlk:flow sp.d
execute if entity @s[tag=rlk_fl_ch] run scoreboard players operation @s flSd = #flSdN fl
execute if entity @s[tag=rlk_fl_ch] run scoreboard players add #flSdN fl 1
scoreboard players set @s flTk -20
execute facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
