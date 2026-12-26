# @s = 날아가는 것(그 자리와 방향). #mbPX #mbPZ 의 자리가 다음 걸음에 쓸리면 1: 앞으로 한 걸음, 옆으로 반너비와 아바타의 반지름까지
execute unless function rlk:mboss/mv/local run return fail
execute if entity @s[tag=rlk_rd_pl] if score #mbLs mb matches -1200..1200 if score #mbLf mb matches -900..1799 run return 1
execute if entity @s[tag=rlk_rd_pl] run return fail
execute unless score #mbLs mb matches -1100..1100 run return fail
# 마지막 걸음은 0.5칸뿐이다
execute if score @s rdm matches 0 unless score #mbLf mb matches -900..499 run return fail
execute if score #mbLf mb matches -900..1099 run return 1
return fail
