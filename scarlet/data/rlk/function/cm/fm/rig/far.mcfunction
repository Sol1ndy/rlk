# round Z: the rig is not whole within 8 blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before, then the parts onto the brain (the tick moves them there anyway).
function rlk:cm/fm/rig/select
execute store result score #fmCount tmp if entity @e[tag=rlk_fm_this]
execute unless score #fmCount tmp matches 8 run function rlk:cm/fm/rig/rebuild
execute unless score #fmCount tmp matches 8 run function rlk:cm/fm/rig/select
tp @e[tag=rlk_fm_this] ~ ~ ~
