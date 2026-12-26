# Internal: #pgW view 의 색을 이 틱에 그대로 건다 (@s = 플레이어)
function rlk:view/post/grade_off
execute if score #pgW view matches 1 run posteffect add @s rlk:play_moon
execute if score #pgW view matches 2 run posteffect add @s rlk:play_red
execute if score #pgW view matches 4 run posteffect add @s rlk:play_rd
scoreboard players operation #pgS view = #pgW view
# 건 차례로 그려진다: 낮은 체력의 화면이 걸려 있으면 이 위에 다시 건다
execute if score #low sk matches 1 run posteffect remove @s rlk:lowhp
execute if score #low sk matches 1 run posteffect add @s rlk:lowhp
