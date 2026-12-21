# 구역 건설 (levelup8_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -58 200 -16 -54 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -58 200 -3 -56 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -55 200 -5 -51 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -60 210 -18 -60 210 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 207 -16 -60 207 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -60 201 -9 -60 210 -9 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 210 -2 -41 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 204 -16 -41 204 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 209 -12 -41 210 -7 minecraft:stone
execute if score #zs room matches 2 run fill -41 210 -19 -41 210 -18 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 210 -16 -41 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 201 -20 -41 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -60 210 -20 -58 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 208 -20 -56 209 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -54 209 -20 -52 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 210 -1 -48 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -49 210 -1 -46 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -57 203 -1 -57 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 204 -1 -56 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -5 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -44 202 -4 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -44 201 -16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -53 201 -16 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -46 201 -6 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -49 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -52 201 -10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -51 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -56 201 -2 run function rlk:room/prop/f_petal
return 3
