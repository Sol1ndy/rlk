# 구역 건설 (levelup3_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -41 201 20 -41 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 39 -42 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -59 201 20 -42 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -46 200 35 -43 200 38 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -51 200 19 -50 200 22 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -44 200 7 -42 200 10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 208 9 -60 209 10 minecraft:stone
execute if score #zs room matches 3 run fill -60 204 10 -60 204 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 205 7 -60 205 8 minecraft:stone
execute if score #zs room matches 3 run fill -41 203 5 -41 206 10 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 210 3 -41 210 8 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 203 17 -41 204 18 minecraft:stone
execute if score #zs room matches 3 run fill -41 203 7 -41 206 8 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 207 12 -41 210 14 minecraft:stone
execute if score #zs room matches 3 run fill -41 208 15 -41 210 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -42 205 0 -41 205 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -52 201 0 -51 202 0 minecraft:stone
execute if score #zs room matches 3 run fill -57 207 0 -54 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -60 209 24 -60 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 33 -60 210 33 minecraft:stone
execute if score #zs room matches 3 run fill -60 206 28 -60 206 30 minecraft:stone
execute if score #zs room matches 3 run fill -60 210 35 -60 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 203 35 -41 204 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -43 210 39 -42 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -56 210 39 -56 210 39 minecraft:stone
execute if score #zs room matches 3 run fill -53 201 39 -49 202 39 minecraft:stone
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 20 -42 210 38 minecraft:air
execute if score #zs room matches 3 run fill -57 201 4 -57 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 5 -58 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 6 -50 201 9 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 8 -59 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 8 -49 201 8 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -58 201 33 -58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 34 -59 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 34 -49 201 34 minecraft:podzol
execute if score #zs room matches 3 run fill -50 201 35 -48 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 37 -48 201 38 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 35 -51 201 38 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 35 -51 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 37 -58 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 37 -58 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 24 -58 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -59 208 24 -58 208 25 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 26 -58 207 28 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 26 -58 208 28 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 11 -53 199 15 minecraft:stone
execute if score #zs room matches 4 run fill -51 186 11 -41 199 15 minecraft:stone
execute if score #zs room matches 5 run fill -54 186 26 -49 199 32 minecraft:stone
execute if score #zs room matches 5 run fill -59 186 12 -54 186 14 minecraft:moss_block
execute if score #zs room matches 5 run fill -59 187 12 -54 188 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 189 12 -54 201 14 minecraft:air
execute if score #zs room matches 6 run fill -50 186 12 -42 186 14 minecraft:moss_block
execute if score #zs room matches 6 run fill -50 187 12 -42 188 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -50 189 12 -42 201 14 minecraft:air
execute if score #zs room matches 6 run fill -53 186 27 -50 186 31 minecraft:moss_block
execute if score #zs room matches 6 run fill -53 187 27 -50 188 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -53 189 27 -50 201 31 minecraft:air
execute if score #zs room matches 6 positioned -48 201 33 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 6 positioned -57 201 3 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned -46 201 6 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 6 positioned -45 201 19 run function rlk:room/prop/f_stump
execute if score #zs room matches 6 positioned -44 201 15 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -57 203 37 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -42 201 21 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -45 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -46 201 38 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -51 201 28 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -44 201 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -54 201 30 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -43 201 37 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -58 202 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -59 201 32 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -43 201 33 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -54 201 5 run function rlk:room/prop/f_grass
execute if score #zs room matches 7 positioned -44 201 23 run function rlk:room/prop/f_tree_b
execute if score #zs room matches 7 positioned -55 201 23 run function rlk:room/prop/f_tree_a
return 7
