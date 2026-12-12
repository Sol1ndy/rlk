# @s = 구역 표식 (room/zone_build): 남은 조각을 이 틱에 모두 짓는다(미리 지은 것이 없으면 전부)
function rlk:room/zb_slice
execute unless entity @s[tag=rlk_zbd] run function rlk:room/zb_rest
