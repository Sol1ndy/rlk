# 구역 건설 (levelup3_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -49 200 -11 -46 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -53 200 -12 -51 200 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 210 -16 -60 210 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -60 210 -9 -60 210 -5 minecraft:stone
execute if score #zs room matches 2 run fill -60 201 -14 -60 210 -14 minecraft:oak_log
execute if score #zs room matches 2 run fill -60 209 -14 -60 209 -9 minecraft:stone
execute if score #zs room matches 2 run fill -60 205 -6 -60 207 -3 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -16 -41 203 -14 minecraft:stone
execute if score #zs room matches 2 run fill -41 207 -3 -41 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 202 -11 -41 203 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 201 -10 -41 210 -10 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 210 -8 -41 210 -4 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -56 209 -20 -51 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -50 208 -20 -50 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -60 201 -20 -60 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -47 206 -20 -42 206 -20 minecraft:stone
execute if score #zs room matches 2 run fill -53 208 -1 -49 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill -43 201 -1 -43 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -47 208 -1 -44 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -10 -42 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -17 -42 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -14 -44 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -14 -44 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -10 -56 206 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -57 207 -10 -56 207 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -11 -56 206 -11 minecraft:stone
execute if score #zs room matches 2 run fill -57 207 -11 -56 207 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -45 201 -8 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -59 201 -5 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned -59 201 -19 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -55 201 -13 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -59 201 -7 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -47 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -58 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -55 201 -17 run function rlk:room/prop/f_flower
return 3
