# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 손이 자루를 쥔다(다섯 번, 점점 낮게, 번개와 함께)
# 다섯 번 가운데 몇 번째인가는 패턴의 틱에서 안다
execute if score #pt rdm matches ..17 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_1
execute if score #pt rdm matches 18..23 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_2
execute if score #pt rdm matches 24..29 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_3
execute if score #pt rdm matches 30..35 at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_4
execute if score #pt rdm matches 36.. at @a[tag=player,limit=1] run function rlk:boss/raiden/fx/e/p3/grip_5
