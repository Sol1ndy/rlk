# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 카메라는 플레이어의 등 뒤 3.5칸이다: 그 뒤로 이어진 가닥은 화면에서 굵은 막대가 되어 날과 플레이어를 가린다. 끝에서 5칸 앞, 곧 지나쳐 갈 자리에 플레이어가 있고 끝이 플레이어보다 카메라에 가까우면(보는 쪽으로 50칸 앞에서 잰다) 플레이어의 0.6칸 뒤에서 끝낸다
$execute rotated ~ 0 positioned ^ ^ ^$(l) positioned ^ ^ ^-5 if entity @e[tag=rlk_body,distance=..2.5] positioned ^ ^ ^5 rotated as @a[tag=player,limit=1] rotated ~ 0 positioned ^ ^ ^50 if entity @e[tag=rlk_body,distance=..49.2] store result storage rlk:rdm fx.l float 0.1 run scoreboard players remove #rdfR tmp 44
function rlk:boss/raiden/fx/e/streak_l with storage rlk:rdm fx
