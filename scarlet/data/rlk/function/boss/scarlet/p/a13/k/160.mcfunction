# A13 pattern tick 160.
function rlk:boss/scarlet/g/st/side
function rlk:boss/scarlet/g/cut/aim {s:170}
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~75 0 positioned ^ ^ ^4.4 positioned ~ 201 ~ run function rlk:boss/scarlet/g/bolt
kill @e[type=minecraft:item_display,tag=rlk_hr_tr_a13_152]
