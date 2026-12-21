# 구역 건설 (levelup2_6, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 3 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -46 200 16 -42 200 18 minecraft:gravel
execute if score #zs room matches 3 run fill -54 200 -4 -50 200 -3 minecraft:calcite
execute if score #zs room matches 3 run fill -50 200 -3 -47 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -53 200 -9 -50 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 209 -12 -60 210 -12 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -2 -60 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 210 -3 -60 210 -1 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 -5 -41 201 -5 minecraft:calcite
execute if score #zs room matches 3 run fill -41 202 -16 -41 205 -14 minecraft:calcite
execute if score #zs room matches 3 run fill -41 201 -11 -41 202 -10 minecraft:prismarine
execute if score #zs room matches 3 run fill -45 205 -20 -41 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -54 207 -20 -49 208 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -48 210 -20 -45 210 -20 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 207 5 -60 207 6 minecraft:prismarine
execute if score #zs room matches 3 run fill -60 210 10 -60 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 209 7 -60 209 7 minecraft:prismarine
execute if score #zs room matches 3 run fill -41 201 1 -41 201 4 minecraft:prismarine
execute if score #zs room matches 3 run fill -41 208 1 -41 209 5 minecraft:calcite
execute if score #zs room matches 3 run fill -49 209 19 -46 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -59 202 19 -59 203 19 minecraft:calcite
execute if score #zs room matches 3 run fill -54 209 19 -49 210 19 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 3 run fill -51 201 19 -47 201 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -55 210 19 -50 210 19 minecraft:birch_leaves[persistent=true]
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
execute if score #zs room matches 3 run fill -57 201 9 -56 201 12 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 9 -56 202 12 minecraft:podzol
execute if score #zs room matches 3 run fill -57 201 13 -57 201 13 minecraft:dirt
execute if score #zs room matches 3 run fill -57 202 13 -57 202 13 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -5 -42 202 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -44 203 -5 -42 203 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -4 -42 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -43 203 -4 -42 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 7 -56 207 8 minecraft:calcite
execute if score #zs room matches 4 run fill -57 208 7 -56 208 8 minecraft:podzol
execute if score #zs room matches 4 run fill -53 186 -14 -41 199 -9 minecraft:stone
execute if score #zs room matches 5 run fill -50 186 8 -41 199 12 minecraft:stone
execute if score #zs room matches 5 run fill -52 186 -13 -42 186 -10 minecraft:clay
execute if score #zs room matches 5 run fill -52 187 -13 -42 188 -10 minecraft:water
execute if score #zs room matches 5 run fill -52 189 -13 -42 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -49 186 9 -42 186 11 minecraft:clay
execute if score #zs room matches 6 run fill -49 187 9 -42 188 11 minecraft:water
execute if score #zs room matches 6 run fill -49 189 9 -42 201 11 minecraft:air
execute if score #zs room matches 6 run fill -54 199 -6 -50 199 -5 minecraft:clay
execute if score #zs room matches 6 run fill -54 200 -6 -50 200 -5 minecraft:water
execute if score #zs room matches 6 run fill -45 199 0 -44 199 6 minecraft:clay
execute if score #zs room matches 6 run fill -45 200 0 -44 200 6 minecraft:water
execute if score #zs room matches 6 run fill -48 199 5 -46 199 6 minecraft:clay
execute if score #zs room matches 6 run fill -48 200 5 -46 200 6 minecraft:water
execute if score #zs room matches 6 run fill -54 200 -7 -54 200 -7 minecraft:sand
execute if score #zs room matches 6 run fill -51 200 -7 -50 200 -7 minecraft:sand
execute if score #zs room matches 6 run fill -49 200 -6 -49 200 -6 minecraft:sand
execute if score #zs room matches 6 run fill -55 200 -5 -55 200 -4 minecraft:sand
execute if score #zs room matches 6 run fill -43 200 2 -43 200 4 minecraft:sand
execute if score #zs room matches 6 run fill -49 200 5 -49 200 6 minecraft:sand
execute if score #zs room matches 6 run setblock -53 200 -6 minecraft:seagrass
execute if score #zs room matches 6 run setblock -52 200 -5 minecraft:seagrass
execute if score #zs room matches 6 run setblock -48 200 5 minecraft:seagrass
execute if score #zs room matches 6 run setblock -48 200 6 minecraft:sea_pickle[pickles=1,waterlogged=true]
execute if score #zs room matches 6 run setblock -45 200 5 minecraft:sea_pickle[pickles=2,waterlogged=true]
execute if score #zs room matches 6 run setblock -44 200 0 minecraft:seagrass
execute if score #zs room matches 6 run setblock -44 200 6 minecraft:seagrass
execute if score #zs room matches 6 positioned -46 201 -9 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -53 201 -11 run function rlk:room/prop/fo_col_b
execute if score #zs room matches 6 positioned -50 201 12 run function rlk:room/prop/fo_pipe_x
execute if score #zs room matches 6 positioned -57 201 -1 run function rlk:room/prop/fo_rock
execute if score #zs room matches 6 positioned -55 201 4 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 6 positioned -55 203 12 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 6 positioned -57 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -47 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -44 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -46 201 0 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -43 201 7 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -54 201 15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -55 201 -9 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -50 201 -15 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -58 202 5 run function rlk:room/prop/fo_white
execute if score #zs room matches 6 positioned -42 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 201 -2 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -49 201 -16 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -54 203 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 8 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -51 201 11 run function rlk:room/prop/fo_flower
execute if score #zs room matches 6 positioned -56 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock -57 209 7 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -56 201 -4 run function rlk:room/prop/fo_tree
return 7
