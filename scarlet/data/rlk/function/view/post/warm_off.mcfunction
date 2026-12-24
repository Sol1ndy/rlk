# Internal: view/post/warm 의 끝
execute as @a[tag=player] run function rlk:view/post/parry_off
function rlk:view/post/hit_off
execute as @a[tag=player] unless score #low sk matches 1 run posteffect remove @s rlk:lowhp
function rlk:view/post/ult_off
execute as @a[tag=player] run function rlk:view/post/yellow_off
function rlk:view/post/cut_off
