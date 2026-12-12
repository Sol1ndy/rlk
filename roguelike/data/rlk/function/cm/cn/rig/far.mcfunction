# round Z: the rig is not whole within 8 blocks (the brain was carried far in one tick, a part is missing, /reload):
# the whole-world select, count and rebuild as before.
function rlk:cm/cn/rig/select
execute store result score #cnCount tmp if entity @e[tag=rlk_cn_this]
execute unless score #cnCount tmp matches 11 run function rlk:cm/cn/rig/rebuild
execute unless score #cnCount tmp matches 11 run function rlk:cm/cn/rig/select
