# 보는 쪽 앞의 적 (at 아바타 rotated 그쪽 0; view/lock 이 몸이 보는 쪽, 거기에 없으면 화면이 보는 쪽으로 부른다): 앞 1.3칸의 반지름 1.1 과 앞 3칸의 반지름 2.4 = 정면에서 약 55도까지, 5.4칸까지
execute positioned ^ ^ ^1.3 run tag @e[tag=rlk_mob,distance=..1.1] add rlk_lkc
execute positioned ^ ^ ^3 run tag @e[tag=rlk_mob,distance=..2.4] add rlk_lkc
execute positioned ^ ^ ^1.5 run tag @e[tag=rlk_lkc,sort=nearest,limit=1] add rlk_lock
