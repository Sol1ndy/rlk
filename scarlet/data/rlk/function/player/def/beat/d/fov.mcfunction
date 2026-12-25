# 느린 화면의 시야 {v}(이동 속도 수정자: 달리기 시야와 같은 길, 값의 반이 시야각에 걸린다). 클라이언트가 틱마다 남은 차이의 반씩 따라간다
execute as @a[tag=player] run attribute @s minecraft:movement_speed modifier remove rlk:beat_fov
$execute as @a[tag=player,limit=1] unless score @s devMode matches 1 run attribute @s minecraft:movement_speed modifier add rlk:beat_fov $(v) add_multiplied_total
