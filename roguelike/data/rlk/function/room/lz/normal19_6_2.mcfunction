# 구역 건설 (normal19_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -49 200 12 -45 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -45 200 4 -42 200 6 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -53 200 15 -50 200 17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 202 12 -60 205 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 203 10 -60 204 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 204 10 -60 205 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 206 2 -60 208 2 minecraft:stone
execute if score #zs room matches 2 run fill -60 208 10 -60 210 10 minecraft:stone
execute if score #zs room matches 2 run fill -60 209 0 -60 210 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 208 14 -41 210 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 208 10 -41 209 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -41 206 13 -41 206 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 205 0 -58 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -59 208 0 -59 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -46 209 0 -42 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -50 204 0 -45 206 0 minecraft:stone
execute if score #zs room matches 2 run fill -52 206 0 -49 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -55 201 0 -55 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -50 201 19 -50 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -53 210 19 -50 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -50 202 19 -47 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -59 201 9 -57 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 10 -56 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 11 -56 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 14 -57 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 15 -58 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 10 -58 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 10 -58 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 11 -57 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 11 -57 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 18 -52 206 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -54 207 18 -52 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 3 -50 206 4 minecraft:stone
execute if score #zs room matches 2 run fill -51 207 3 -50 207 4 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 18 -51 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -51 207 18 -51 207 18 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 3 -55 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 3 -55 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 4 -57 207 5 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 4 -57 208 5 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 5 -56 207 5 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 5 -56 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned -59 203 11 run function rlk:room/prop/f_log_z
execute if score #zs room matches 2 positioned -44 201 16 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 2 positioned -50 201 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -53 201 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -45 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -54 201 12 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -46 201 6 run function rlk:room/prop/f_grass
return 3
