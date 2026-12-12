# 구역 건설 (normal21_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -57 -10 200 -56 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 200 -47 -8 200 -46 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -13 200 -57 -10 200 -55 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -7 200 -54 -3 200 -51 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -57 -20 208 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 -50 -20 204 -50 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -52 -20 210 -52 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -60 -1 202 -55 minecraft:stone
execute if score #zs room matches 2 run fill -1 205 -47 -1 208 -45 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 201 -51 -1 210 -51 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 -54 -1 210 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 201 -60 -5 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 210 -60 -11 210 -60 minecraft:stone
execute if score #zs room matches 2 run fill -7 210 -60 -7 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 201 -60 -14 202 -60 minecraft:stone
execute if score #zs room matches 2 run fill -15 209 -41 -15 210 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 207 -41 -6 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -9 201 -41 -6 203 -41 minecraft:stone
execute if score #zs room matches 2 run fill -9 210 -41 -6 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 208 -41 -8 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 positioned -2 201 -47 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -2 201 -44 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -7 201 -43 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -4 201 -49 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -17 201 -59 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -14 201 -50 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -10 201 -52 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -16 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -3 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -5 201 -57 run function rlk:room/prop/f_tree_a
return 3
