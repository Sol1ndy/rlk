# @s = 미리 짓는 구역 표식: 한 조각. 마지막 조각(문이 열릴 때 짓는 것)만 남으면 미리 짓기 끝(rlk_zbd) + 이 구역에 붙은 문 자리를 다시 그린다 —
# 이 구역의 벽이 닫힌 문(두 벽 두께)의 건너편 절반을 덮었으므로. 보이는 닫힌 문은 그대로 검은 콘크리트, 숨은 문은 그리지 않는다(room/door_draw).
# 문이 열리는 것은 room/door_reveal 에서
function rlk:room/zb_slice
scoreboard players remove #zn room 1
execute if score @s zs < #zn room run return 0
tag @s remove rlk_zpb
tag @s add rlk_zbd
scoreboard players operation #zb tmp = @s zid
execute as @e[tag=rlk_door] if score @s da = #zb tmp run function rlk:room/door_draw
execute as @e[tag=rlk_door] if score @s db = #zb tmp run function rlk:room/door_draw
