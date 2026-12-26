# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 북: 낮고 크고 짧다. 다섯 북의 높이가 조금씩 다르다(don {p}, p = 1 ~ 5)
# {p} = 북의 번호 1 ~ 5(#dk + 1)
$scoreboard players set #rdfN tmp $(p)
execute if score #rdfN tmp matches ..1 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p2/don_1
execute if score #rdfN tmp matches 2 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p2/don_2
execute if score #rdfN tmp matches 3 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p2/don_3
execute if score #rdfN tmp matches 4 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p2/don_4
execute if score #rdfN tmp matches 5.. at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p2/don_5
