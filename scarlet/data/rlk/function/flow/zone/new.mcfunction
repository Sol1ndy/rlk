# 새 자리 표시 몹 (@s = 몹, at @s; 소환한 틱): 세대, 체력(mob/hp_init 이 mhp0 을 씀), 타격 시계(첫 20틱 쉼), 몸 쪽을 봄
# (summon 은 회전을 물려받지 않음)
tag @s remove rlk_fl_new
scoreboard players operation @s flGn = #flGen fl
execute if entity @s[tag=rlk_fl_dm] run scoreboard players operation @s flGn = #flDg fl
scoreboard players set @s flTk -20
execute if entity @s[tag=rlk_fl_ch] run scoreboard players set @s mhp0 60
execute if entity @s[tag=rlk_fl_tr] run scoreboard players set @s mhp0 120
execute if entity @s[tag=rlk_elite] run scoreboard players set @s mhp0 320
execute if entity @s[tag=rlk_fl_dm] run scoreboard players set @s mhp0 200
execute facing entity @e[tag=rlk_body,limit=1] feet run tp @s ~ ~ ~ ~ 0
