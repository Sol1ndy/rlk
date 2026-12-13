# round Z: the rig is not whole within 8 blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before, then the parts onto the brain (the tick moves them there anyway).
function rlk:cm/ar/rig/select
execute store result score #arCount tmp if entity @e[tag=rlk_ar_this]
execute unless score #arCount tmp matches 11 run function rlk:cm/ar/rig/rebuild
execute unless score #arCount tmp matches 11 run function rlk:cm/ar/rig/select
tp @e[tag=rlk_ar_this] ~ ~ ~
