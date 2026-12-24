# A9 pattern tick 40
function rlk:view/post/fov_off
execute as @a[tag=player,limit=1] run function rlk:view/post/yellow_off
scoreboard players set #done hr 1
