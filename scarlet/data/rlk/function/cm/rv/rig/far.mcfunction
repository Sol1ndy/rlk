# round Z: the rig is not whole within 8 blocks (the brain went far in one tick, a part is missing, /reload): the
# whole-world select, count and rebuild as before, then the parts onto the brain (rig/face moves them there anyway)
function rlk:cm/rv/rig/select
execute store result score #c2n tmp if entity @e[tag=rlk_rv_this]
execute unless score #c2n tmp matches 11 run function rlk:cm/rv/rig/rebuild
tp @e[tag=rlk_rv_this] ~ ~ ~
