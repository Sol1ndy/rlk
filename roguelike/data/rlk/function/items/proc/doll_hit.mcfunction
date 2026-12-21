execute unless score #k168 snd matches 1 run function rlk:snd/f179
# 방어력의 #dollPm‰ 바위 원소 피해
data modify storage rlk:tune m_tailor_doll.obj set value "def"
execute store result storage rlk:tune m_tailor_doll.pm int 1 run scoreboard players get #dollPm tmp
execute as @a[tag=player,limit=1] run function rlk:items/calc_stat with storage rlk:tune m_tailor_doll
scoreboard players set #skillDmg tmp 0
scoreboard players set #stunHit tmp 0
scoreboard players set #elem tmp 5
scoreboard players set #elU tmp 1000
scoreboard players set #sub itv 1
# 쏘는 연출(items/fx/shot)이 대상을 향하도록 대상을 먼저 고른다(rlk_hit → rlk_abt)
tag @e[tag=rlk_mob,distance=..10,sort=nearest,limit=1] add rlk_hit
tag @e[tag=rlk_hit,limit=1] add rlk_abt
scoreboard players set #aqE eng 5
scoreboard players set #bi eng 0
execute positioned ~ ~0.8 ~ facing entity @e[tag=rlk_abt,limit=1] eyes run function rlk:items/fx/shot
tag @e[tag=rlk_abt] remove rlk_abt
scoreboard players operation #dmgBase tmp = #dmg tmp
execute as @e[tag=rlk_hit] at @s run function rlk:combat/apply_reset
tag @e[tag=rlk_hit] remove rlk_hit
scoreboard players set #sub itv 0
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] run function rlk:char/after_hit
