# 싸움 중의 시야를 바꾼다 {v} (홍련의 패턴: tools/mboss_scarlet/s3lib.py 의 PB.fov). v 는 이동 속도에 곱하는 몫이고 클라이언트가 시야각으로 옮긴다: 0.33 이면 그림이 0.81배
# (카메라가 물러선 느낌), 0.165 면 0.90배, -0.14 면 1.10배(다가선 느낌). 다섯 틱쯤에 걸쳐 저절로 이어진다. 플레이어는 좌석에 앉아 있고 아바타가 따로 걸으므로 걷는
# 속도는 그대로다. 되돌리기는 view/post/fov_off: 패턴의 끝과 취소, 연출 카메라(view/post/scene_in), 모든 끝(view/post/clear)에서 부른다
execute as @a[tag=player] run attribute @s minecraft:movement_speed modifier remove rlk:pat_fov
$execute as @a[tag=player] unless score @s devMode matches 1 run attribute @s minecraft:movement_speed modifier add rlk:pat_fov $(v) add_multiplied_total
