# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 시계의 소용돌이 {i}(0 ~ 11): 부른 자리에서 보는 쪽(가운데)을 향해 11틱에 열려 ring_shut 까지 천천히 돈다. 어둡고 테두리만 가늘게 밝다. 뒤에서 보아도 같다. 태그 rlk_rd_rg, rlk_rd_rg<i>. 같은 번호를 다시 부르면 앞의 것을 거둔다
$kill @e[type=minecraft:item_display,tag=rlk_rd_rg$(i)]
$execute store result storage rlk:rdm fx.a float 2.4 run scoreboard players set #rdfA tmp $(i)
$execute store result storage rlk:rdm fx.i int 1 run scoreboard players set #rdfA tmp $(i)
function rlk:boss/raiden/fx/e/p3/ring_new with storage rlk:rdm fx
