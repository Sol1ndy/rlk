# 이동 키로 정한 쪽의 적 (at 아바타 rotated 그쪽 0; combat/face): 그쪽에서 약 40도 안, 5칸까지에서 앞쪽에 가까운 적 하나를 고른다(rlk_lock). 앞 1.4칸의 반지름 0.95 와 앞 3.2칸의
# 반지름 2. 그 밖의 적은 고르지 않는다: 누른 쪽으로 나간다
execute positioned ^ ^ ^1.4 run tag @e[tag=rlk_mob,distance=..0.95] add rlk_lkc
execute positioned ^ ^ ^3.2 run tag @e[tag=rlk_mob,distance=..2] add rlk_lkc
execute positioned ^ ^ ^1.5 run tag @e[tag=rlk_lkc,sort=nearest,limit=1] add rlk_lock
tag @e[tag=rlk_lkc] remove rlk_lkc
