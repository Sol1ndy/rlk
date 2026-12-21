scoreboard players set #stars itv 0
execute unless score #k125 snd matches 1 run function rlk:snd/f133
# 피해 계수 = #nightCoef (강화 단계로 조정)
execute store result storage rlk:tune m_night_stars.coef int 1 run scoreboard players get #nightCoef tmp
execute as @a[tag=player,limit=1] run function rlk:char/dmg_calc with storage rlk:tune m_night_stars
scoreboard players set #skillDmg tmp 0
scoreboard players set #stunHit tmp 0
scoreboard players set #elem tmp 4
scoreboard players set #elU tmp 1000
scoreboard players set #sub itv 1
# 쏘는 연출(items/fx/shot)이 대상을 향하도록 대상을 먼저 고른다(rlk_hit → rlk_abt)
tag @e[tag=rlk_mob,distance=..12,sort=nearest,limit=1] add rlk_hit
tag @e[tag=rlk_hit,limit=1] add rlk_abt
scoreboard players set #aqE eng 4
scoreboard players set #bi eng 0
execute positioned ~ ~2.4 ~ facing entity @e[tag=rlk_abt,limit=1] eyes run function rlk:items/fx/shot
tag @e[tag=rlk_abt] remove rlk_abt
scoreboard players operation #dmgBase tmp = #dmg tmp
execute as @e[tag=rlk_hit] at @s run function rlk:combat/apply_reset
tag @e[tag=rlk_hit] remove rlk_hit
scoreboard players set #sub itv 0
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] run function rlk:char/after_hit
