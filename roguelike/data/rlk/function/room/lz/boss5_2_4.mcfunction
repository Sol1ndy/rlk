# 구역 건설 (boss5_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -41 200 20 -38 200 21 minecraft:gravel
execute if score #zs room matches 5 run fill -53 200 12 -52 200 15 minecraft:gravel
execute if score #zs room matches 5 run fill -50 200 34 -47 200 36 minecraft:packed_mud
execute if score #zs room matches 5 run fill -38 200 36 -35 200 37 minecraft:packed_mud
execute if score #zs room matches 5 run fill -52 200 31 -49 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill -56 200 31 -53 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 10 -34 200 11 minecraft:packed_mud
execute if score #zs room matches 5 run fill -44 200 4 -40 200 6 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 0 -60 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 203 0 -60 205 1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 16 -60 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 18 -60 210 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 0 -60 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -52 205 0 -49 208 0 minecraft:andesite
execute if score #zs room matches 5 run fill -54 207 0 -51 208 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 0 -55 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -58 202 0 -56 205 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -54 206 0 -52 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -54 209 0 -53 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 28 -60 210 30 minecraft:calcite
execute if score #zs room matches 5 run fill -60 203 27 -60 204 27 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 207 28 -60 208 31 minecraft:calcite
execute if score #zs room matches 5 run fill -60 204 29 -60 205 30 minecraft:calcite
execute if score #zs room matches 5 run fill -60 201 24 -60 203 24 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 27 -60 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -58 210 39 -57 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -55 208 39 -52 209 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -45 201 39 -45 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -56 203 39 -54 205 39 minecraft:moss_block
execute if score #zs room matches 5 run fill -58 210 39 -53 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill -52 210 39 -47 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 5 -21 204 5 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 10 -21 209 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 203 5 -21 203 8 minecraft:calcite
execute if score #zs room matches 5 run fill -21 205 11 -21 207 16 minecraft:andesite
execute if score #zs room matches 5 run fill -21 206 0 -21 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill -21 204 16 -21 207 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill -38 209 0 -37 209 0 minecraft:tuff
execute if score #zs room matches 5 run fill -25 205 0 -25 206 0 minecraft:tuff
execute if score #zs room matches 5 run fill -22 205 0 -21 206 0 minecraft:calcite
execute if score #zs room matches 5 run fill -21 204 25 -21 206 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 208 21 -21 209 25 minecraft:calcite
execute if score #zs room matches 5 run fill -21 209 25 -21 210 29 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 204 22 -21 207 27 minecraft:andesite
execute if score #zs room matches 5 run fill -39 206 39 -34 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill -38 210 39 -33 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill -31 207 39 -29 209 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 positioned -50 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -46 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -32 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -28 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -25 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -50 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -38 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -55 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -50 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -56 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -51 201 23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -57 201 38 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -58 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -53 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -57 201 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -24 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -36 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -35 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -58 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -45 201 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -23 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -53 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -47 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -51 201 22 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -48 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -59 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -38 201 37 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -56 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -46 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -36 201 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -28 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -45 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -55 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -57 201 35 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -34 201 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -25 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -53 201 30 run function rlk:room/prop/i_petal
return 6
