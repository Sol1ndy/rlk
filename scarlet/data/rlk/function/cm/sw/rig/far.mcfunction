# round Z: the rig is not whole within 8 blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before, then the parts onto the brain (the tick moves them there anyway).
function rlk:cm/sw/rig/select
execute store result score #swCount tmp if entity @e[tag=rlk_sw_this]
execute unless score #swCount tmp matches 8 run function rlk:cm/sw/rig/rebuild
execute unless score #swCount tmp matches 8 run function rlk:cm/sw/rig/select
tp @e[tag=rlk_sw_this] ~ ~ ~
