# 구역 건설 (levelup2_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -41 201 0 -41 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -46 200 8 -44 200 10 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -44 200 13 -43 200 16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -46 200 16 -45 200 17 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -60 201 -17 -60 210 -17 minecraft:oak_log
execute if score #zs room matches 3 run fill -60 205 -17 -60 206 -17 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -60 209 -3 -60 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 208 -4 -60 208 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill -41 209 -4 -41 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 206 -14 -41 209 -12 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 -7 -41 201 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -46 210 -20 -42 210 -20 minecraft:stone
execute if score #zs room matches 3 run fill -54 201 -20 -50 201 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -57 210 -20 -54 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 201 4 -60 204 5 minecraft:stone
execute if score #zs room matches 3 run fill -60 210 11 -60 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 208 0 -60 210 4 minecraft:stone
execute if score #zs room matches 3 run fill -41 209 11 -41 209 16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 206 12 -41 209 15 minecraft:stone
execute if score #zs room matches 3 run fill -41 207 12 -41 209 15 minecraft:stone
execute if score #zs room matches 3 run fill -41 209 2 -41 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -49 208 19 -45 208 19 minecraft:stone
execute if score #zs room matches 3 run fill -48 208 19 -48 210 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -53 201 19 -53 201 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 19 -59 210 19 minecraft:oak_log
execute if score #zs room matches 3 run fill -54 209 19 -49 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 3 run fill -46 201 -7 -42 201 -7 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -6 -47 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -46 201 -5 -46 201 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -4 -45 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -1 -42 201 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 5 -52 201 6 minecraft:podzol
execute if score #zs room matches 3 run fill -51 201 6 -50 201 6 minecraft:podzol
execute if score #zs room matches 3 run fill -52 201 7 -52 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill -56 201 13 -53 201 13 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 14 -57 201 15 minecraft:podzol
execute if score #zs room matches 3 run fill -46 201 -6 -42 201 -6 minecraft:dirt
execute if score #zs room matches 3 run fill -46 202 -6 -42 202 -6 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -5 -45 201 -5 minecraft:dirt
execute if score #zs room matches 3 run fill -45 202 -5 -45 202 -5 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -4 -44 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -44 202 -4 -44 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 -2 -42 201 -2 minecraft:dirt
execute if score #zs room matches 3 run fill -43 202 -2 -42 202 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 7 -58 201 13 minecraft:dirt
execute if score #zs room matches 3 run fill -59 202 7 -58 202 13 minecraft:podzol
execute if score #zs room matches 3 run fill -55 201 7 -53 201 12 minecraft:dirt
execute if score #zs room matches 3 run fill -55 202 7 -53 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 9 -56 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -57 202 9 -56 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 13 -57 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -57 202 13 -57 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -5 -42 202 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -44 203 -5 -42 203 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -4 -42 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -43 203 -4 -42 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 7 -56 207 8 minecraft:stone
execute if score #zs room matches 4 run fill -57 208 7 -56 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -53 186 -14 -41 199 -9 minecraft:stone
execute if score #zs room matches 5 run fill -50 186 8 -41 199 12 minecraft:stone
execute if score #zs room matches 5 run fill -52 186 -13 -42 186 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -52 187 -13 -42 188 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 189 -13 -42 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -49 186 9 -42 186 11 minecraft:moss_block
execute if score #zs room matches 6 run fill -49 187 9 -42 188 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -49 189 9 -42 201 11 minecraft:air
execute if score #zs room matches 6 positioned -59 201 18 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 6 positioned -57 201 -8 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 6 positioned -59 201 -19 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 6 positioned -51 201 -7 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -57 201 -15 run function rlk:room/prop/f_tree_c
execute if score #zs room matches 6 positioned -51 201 11 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 6 positioned -57 201 -17 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -46 201 -8 run function rlk:room/prop/f_petal
execute if score #zs room matches 6 positioned -47 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -42 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -53 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -43 201 9 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -55 201 -19 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -42 201 13 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -59 202 15 run function rlk:room/prop/f_flower
execute if score #zs room matches 6 positioned -52 201 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -47 201 18 run function rlk:room/prop/f_moss
execute if score #zs room matches 6 positioned -49 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 6 positioned -49 201 -17 run function rlk:room/prop/f_grass
return 7
