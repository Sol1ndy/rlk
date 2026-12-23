# #g mb = a volley group that was just answered (grp_hit: a landed hit, a perfect parry or a perfect dodge): its hazards stop
# testing for hits (the strike visuals go on). #mbGrpL remembers it, so a member made later (hz/init) starts harmless:
# one hit per group even when a member is created after the hit.
scoreboard players operation #mbGrpL mb = #g mb
execute as @e[type=minecraft:marker,tag=rlk_mb_hz] if score @s mbHzG = #g mb run scoreboard players set @s mbHzHit 1
