# round Z: the rig is not whole within 8 blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before, then the parts onto the brain (the tick moves them there anyway).
function rlk:cm/sh/rig/select
execute store result score #shCount tmp if entity @e[tag=rlk_sh_this]
execute unless score #shCount tmp matches 8 run function rlk:cm/sh/rig/rebuild
execute unless score #shCount tmp matches 8 run function rlk:cm/sh/rig/select
tp @e[tag=rlk_sh_this] ~ ~ ~
