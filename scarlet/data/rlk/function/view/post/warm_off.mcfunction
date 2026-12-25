# Internal: view/post/warm 의 끝
execute as @a[tag=player] run function rlk:view/post/parry_off
execute as @a[tag=player] run function rlk:view/post/pdodge_off
function rlk:view/post/hit_off
execute as @a[tag=player] unless score #low sk matches 1 run posteffect remove @s rlk:lowhp
function rlk:view/post/ult_off
execute as @a[tag=player] run function rlk:view/post/yellow_off
function rlk:view/post/cut_off
posteffect remove @a[tag=player] rlk:air_red
posteffect remove @a[tag=player] rlk:talk_out
# (그 세 틱 사이에 장면이 끊겨 플레이로 돌아갔으면 다음 틱에 다시 건다)
execute as @a[tag=player] run function rlk:view/post/grade_off
