# A6: glide to the probe point in 3 t (the probe never leaves mv/ok ground); petals where she leaves and along her way.
execute at @s positioned ~ 201 ~ facing entity @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] feet rotated ~ 0 run function rlk:boss/scarlet/fx/p/dash_petals {len:120}
execute at @s rotated as @s rotated ~ 0 positioned ~ ~1.1 ~ run function rlk:boss/scarlet/fx/p/cut_petals
execute at @s rotated as @s rotated ~ 0 positioned ~ 201 ~ run function rlk:boss/scarlet/fx/p/kick_dust {r:12}
execute positioned as @e[type=minecraft:marker,tag=rlk_hr_dp,limit=1] run function rlk:mboss/mv/glide {t:3}
kill @e[type=minecraft:marker,tag=rlk_hr_dp]
