# 이동 키로 정한 쪽, 키가 없으면 화면이 보는 쪽의 먼 적 (at 아바타 rotated 그쪽 0; player/sk/aim_far · b2/aim): 그쪽에서 35 ~ 20도 안(멀수록 좁게)의 가장 가까운 적을 24칸까지 고른다(rlk_sk_tg)
execute positioned ^ ^ ^3.2 run tag @e[tag=rlk_mob,distance=..2] add rlk_lkc
execute positioned ^ ^ ^6.5 run tag @e[tag=rlk_mob,distance=..3.4] add rlk_lkc
execute positioned ^ ^ ^12 run tag @e[tag=rlk_mob,distance=..5] add rlk_lkc
execute positioned ^ ^ ^18 run tag @e[tag=rlk_mob,distance=..6] add rlk_lkc
tag @e[tag=rlk_lkc,sort=nearest,limit=1] add rlk_sk_tg
tag @e[tag=rlk_lkc] remove rlk_lkc
