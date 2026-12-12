# @s = 회복구슬. 플레이어가 흡수 → 최대 체력의 #orbHealPct%(10) 회복 (combat/healorb_heal)
execute as @a[tag=player,limit=1] run function rlk:combat/healorb_heal
particle minecraft:heart ~ ~0.5 ~ 0.3 0.3 0.3 0 10
execute unless score #k22 snd matches 1 run function rlk:snd/f22
kill @s
