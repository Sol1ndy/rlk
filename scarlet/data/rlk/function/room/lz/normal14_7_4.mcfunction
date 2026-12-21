# 구역 건설 (normal14_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -41 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 5 run fill -60 201 20 -41 210 39 minecraft:stone
execute if score #zs room matches 6 run fill -59 201 20 -42 210 39 minecraft:air
execute if score #zs room matches 7 run fill -59 209 20 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 9 run fill -60 201 40 -41 210 59 minecraft:stone
execute if score #zs room matches 10 run fill -59 201 40 -42 210 58 minecraft:air
execute if score #zs room matches 11 run fill -59 209 40 -42 209 58 minecraft:light[level=15]
execute if score #zs room matches 12 run fill -57 200 45 -53 200 47 minecraft:moss_block
execute if score #zs room matches 13 run fill -58 200 46 -54 200 49 minecraft:coarse_dirt
execute if score #zs room matches 14 run fill -49 200 10 -46 200 12 minecraft:packed_mud
execute if score #zs room matches 15 run fill -58 200 40 -56 200 41 minecraft:coarse_dirt
execute if score #zs room matches 16 run fill -53 200 46 -51 200 47 minecraft:gravel
execute if score #zs room matches 17 run fill -50 200 8 -47 200 9 minecraft:moss_block
execute if score #zs room matches 18 run fill -58 200 22 -56 200 23 minecraft:gravel
execute if score #zs room matches 19 run fill -56 200 45 -52 200 46 minecraft:moss_block
execute if score #zs room matches 20 run fill -60 210 5 -60 210 8 minecraft:moss_block
execute if score #zs room matches 21 run fill -60 201 10 -60 210 10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 22 run fill -60 201 2 -60 204 3 minecraft:andesite
execute if score #zs room matches 22 run fill -60 206 2 -60 208 7 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 210 0 -41 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -41 209 6 -41 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -41 209 10 -41 209 14 minecraft:calcite
execute if score #zs room matches 22 run fill -41 209 1 -41 210 1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -41 210 7 -41 210 10 minecraft:moss_block
execute if score #zs room matches 22 run fill -41 207 4 -41 210 4 minecraft:tuff
execute if score #zs room matches 22 run fill -59 203 0 -56 203 0 minecraft:tuff
execute if score #zs room matches 22 run fill -52 202 0 -51 202 0 minecraft:calcite
execute if score #zs room matches 22 run fill -49 203 0 -44 204 0 minecraft:cobblestone
execute if score #zs room matches 22 run fill -48 209 0 -46 209 0 minecraft:moss_block
execute if score #zs room matches 22 run fill -58 201 0 -58 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 22 run fill -60 203 24 -60 206 24 minecraft:tuff
execute if score #zs room matches 22 run fill -60 202 28 -60 202 30 minecraft:andesite
execute if score #zs room matches 22 run fill -60 205 34 -60 205 36 minecraft:calcite
execute if score #zs room matches 22 run fill -60 203 20 -60 205 24 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 209 33 -60 210 36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -60 208 29 -60 210 33 minecraft:calcite
execute if score #zs room matches 22 run fill -41 209 36 -41 209 38 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 201 35 -41 204 38 minecraft:andesite
execute if score #zs room matches 22 run fill -41 204 32 -41 205 36 minecraft:andesite
execute if score #zs room matches 22 run fill -41 208 33 -41 209 34 minecraft:andesite
execute if score #zs room matches 22 run fill -60 210 55 -60 210 55 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -60 203 42 -60 206 45 minecraft:calcite
execute if score #zs room matches 22 run fill -60 209 45 -60 210 45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -60 209 56 -60 210 56 minecraft:moss_block
execute if score #zs room matches 22 run fill -60 203 42 -60 205 42 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 209 41 -60 210 45 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -41 210 42 -41 210 44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -41 201 53 -41 204 57 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 206 53 -41 207 58 minecraft:calcite
execute if score #zs room matches 22 run fill -57 210 59 -52 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -56 210 59 -55 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 22 run fill -46 207 59 -46 207 59 minecraft:andesite
execute if score #zs room matches 22 run fill -59 202 59 -59 205 59 minecraft:calcite
execute if score #zs room matches 22 run fill -59 201 1 -46 201 1 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 2 -59 201 2 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 2 -46 201 2 minecraft:podzol
execute if score #zs room matches 22 run fill -53 201 3 -46 201 3 minecraft:podzol
execute if score #zs room matches 22 run fill -53 201 4 -47 201 4 minecraft:podzol
execute if score #zs room matches 22 run fill -52 201 5 -47 201 5 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 6 -48 201 6 minecraft:podzol
execute if score #zs room matches 22 run fill -53 201 8 -51 201 9 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 10 -59 201 11 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 10 -52 201 10 minecraft:podzol
execute if score #zs room matches 22 run fill -58 201 11 -53 201 11 minecraft:podzol
execute if score #zs room matches 22 run fill -46 201 16 -46 201 16 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 17 -47 201 17 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 17 -43 201 17 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 18 -49 201 18 minecraft:podzol
execute if score #zs room matches 22 run fill -43 201 18 -42 201 18 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 19 -50 201 20 minecraft:podzol
execute if score #zs room matches 22 run fill -51 201 21 -51 201 21 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 24 -46 201 24 minecraft:podzol
execute if score #zs room matches 22 run fill -43 201 24 -42 201 24 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 25 -43 201 25 minecraft:podzol
execute if score #zs room matches 22 run fill -57 201 31 -57 201 32 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 32 -58 201 32 minecraft:podzol
execute if score #zs room matches 22 run fill -56 201 32 -56 201 34 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 33 -59 201 33 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 35 -53 201 35 minecraft:podzol
execute if score #zs room matches 22 run fill -54 201 36 -54 201 37 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 37 -59 201 38 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 37 -55 201 38 minecraft:podzol
execute if score #zs room matches 22 run fill -58 201 38 -56 201 38 minecraft:podzol
execute if score #zs room matches 22 run fill -57 201 39 -57 201 39 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 45 -50 201 51 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 52 -49 201 53 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 53 -48 201 55 minecraft:podzol
execute if score #zs room matches 22 run fill -58 201 2 -56 201 10 minecraft:dirt
execute if score #zs room matches 22 run fill -58 202 2 -56 202 10 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 3 -59 201 9 minecraft:dirt
execute if score #zs room matches 22 run fill -59 202 3 -59 202 9 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 3 -54 201 9 minecraft:dirt
execute if score #zs room matches 22 run fill -55 202 3 -54 202 9 minecraft:podzol
execute if score #zs room matches 22 run fill -53 201 5 -53 201 7 minecraft:dirt
execute if score #zs room matches 22 run fill -53 202 5 -53 202 7 minecraft:podzol
execute if score #zs room matches 22 run fill -46 201 17 -46 201 18 minecraft:dirt
execute if score #zs room matches 22 run fill -46 202 17 -46 202 18 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 18 -47 201 18 minecraft:dirt
execute if score #zs room matches 22 run fill -48 202 18 -47 202 18 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 18 -44 201 18 minecraft:dirt
execute if score #zs room matches 22 run fill -45 202 18 -44 202 18 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 19 -48 201 19 minecraft:dirt
execute if score #zs room matches 22 run fill -49 202 19 -48 202 19 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 19 -44 201 19 minecraft:dirt
execute if score #zs room matches 22 run fill -44 202 19 -44 202 19 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 20 -49 201 23 minecraft:dirt
execute if score #zs room matches 22 run fill -49 202 20 -49 202 23 minecraft:podzol
execute if score #zs room matches 22 run fill -50 201 21 -50 201 21 minecraft:dirt
execute if score #zs room matches 22 run fill -50 202 21 -50 202 21 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 23 -46 201 23 minecraft:dirt
execute if score #zs room matches 22 run fill -48 202 23 -46 202 23 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 23 -44 201 24 minecraft:dirt
execute if score #zs room matches 22 run fill -44 202 23 -44 202 24 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 24 -45 201 24 minecraft:dirt
execute if score #zs room matches 22 run fill -45 202 24 -45 202 24 minecraft:podzol
execute if score #zs room matches 22 run fill -58 201 33 -57 201 37 minecraft:dirt
execute if score #zs room matches 22 run fill -58 202 33 -57 202 37 minecraft:podzol
execute if score #zs room matches 22 run fill -59 201 34 -59 201 36 minecraft:dirt
execute if score #zs room matches 22 run fill -59 202 34 -59 202 36 minecraft:podzol
execute if score #zs room matches 22 run fill -56 201 35 -56 201 37 minecraft:dirt
execute if score #zs room matches 22 run fill -56 202 35 -56 202 37 minecraft:podzol
execute if score #zs room matches 22 run fill -55 201 36 -55 201 36 minecraft:dirt
execute if score #zs room matches 22 run fill -55 202 36 -55 202 36 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 46 -49 201 51 minecraft:dirt
execute if score #zs room matches 22 run fill -49 202 46 -49 202 51 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 50 -48 201 52 minecraft:dirt
execute if score #zs room matches 22 run fill -48 202 50 -48 202 52 minecraft:podzol
execute if score #zs room matches 22 run fill -42 201 50 -42 201 50 minecraft:dirt
execute if score #zs room matches 22 run fill -42 202 50 -42 202 50 minecraft:podzol
execute if score #zs room matches 22 run fill -47 201 52 -47 201 55 minecraft:dirt
execute if score #zs room matches 22 run fill -47 202 52 -47 202 55 minecraft:podzol
execute if score #zs room matches 22 run fill -46 201 53 -46 201 55 minecraft:dirt
execute if score #zs room matches 22 run fill -46 202 53 -46 202 55 minecraft:podzol
execute if score #zs room matches 22 run fill -43 201 58 -42 201 58 minecraft:dirt
execute if score #zs room matches 22 run fill -43 202 58 -42 202 58 minecraft:podzol
execute if score #zs room matches 22 run fill -49 201 45 -49 201 45 minecraft:stone_bricks
execute if score #zs room matches 22 run fill -49 202 45 -49 202 45 minecraft:podzol
execute if score #zs room matches 22 run fill -47 201 19 -45 202 22 minecraft:dirt
execute if score #zs room matches 22 run fill -47 203 19 -45 203 22 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 20 -48 202 22 minecraft:dirt
execute if score #zs room matches 22 run fill -48 203 20 -48 203 22 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 20 -44 202 22 minecraft:dirt
execute if score #zs room matches 22 run fill -44 203 20 -44 203 22 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 23 -45 202 23 minecraft:dirt
execute if score #zs room matches 22 run fill -45 203 23 -45 203 23 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 49 -42 202 49 minecraft:dirt
execute if score #zs room matches 22 run fill -48 203 49 -42 203 49 minecraft:podzol
execute if score #zs room matches 22 run fill -47 201 50 -43 202 50 minecraft:dirt
execute if score #zs room matches 22 run fill -47 203 50 -43 203 50 minecraft:podzol
execute if score #zs room matches 22 run fill -47 201 51 -46 202 51 minecraft:dirt
execute if score #zs room matches 22 run fill -47 203 51 -46 203 51 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 51 -42 202 51 minecraft:dirt
execute if score #zs room matches 22 run fill -44 203 51 -42 203 51 minecraft:podzol
execute if score #zs room matches 22 run fill -43 201 52 -42 202 57 minecraft:dirt
execute if score #zs room matches 22 run fill -43 203 52 -42 203 57 minecraft:podzol
execute if score #zs room matches 22 run fill -44 201 53 -44 202 55 minecraft:dirt
execute if score #zs room matches 22 run fill -44 203 53 -44 203 55 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 54 -45 202 55 minecraft:dirt
execute if score #zs room matches 22 run fill -45 203 54 -45 203 55 minecraft:podzol
execute if score #zs room matches 22 run fill -42 201 42 -42 202 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 22 run fill -42 203 42 -42 203 43 minecraft:podzol
execute if score #zs room matches 22 run fill -45 201 44 -43 202 45 minecraft:mossy_stone_bricks
execute if score #zs room matches 22 run fill -45 203 44 -43 203 45 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 42 -43 202 43 minecraft:stone_bricks
execute if score #zs room matches 22 run fill -48 203 42 -43 203 43 minecraft:podzol
execute if score #zs room matches 22 run fill -48 201 44 -46 202 48 minecraft:stone_bricks
execute if score #zs room matches 22 run fill -48 203 44 -46 203 48 minecraft:podzol
execute if score #zs room matches 23 run fill -42 201 44 -42 202 48 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -42 203 44 -42 203 48 minecraft:podzol
execute if score #zs room matches 23 run fill -45 201 46 -43 202 48 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -45 203 46 -43 203 48 minecraft:podzol
execute if score #zs room matches 23 run fill -54 201 42 -54 206 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -54 207 42 -54 207 43 minecraft:podzol
execute if score #zs room matches 23 run fill -53 201 43 -53 206 43 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -53 207 43 -53 207 43 minecraft:podzol
execute if score #zs room matches 23 run fill -43 201 31 -42 206 33 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -43 207 31 -42 207 33 minecraft:podzol
execute if score #zs room matches 23 run fill -55 201 43 -55 206 43 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -55 207 43 -55 207 43 minecraft:podzol
execute if score #zs room matches 23 run fill -54 201 44 -54 206 44 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -54 207 44 -54 207 44 minecraft:podzol
execute if score #zs room matches 23 run fill -52 201 6 -51 207 7 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -52 208 6 -51 208 7 minecraft:podzol
execute if score #zs room matches 23 run fill -42 201 19 -42 207 23 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -42 208 19 -42 208 23 minecraft:podzol
execute if score #zs room matches 23 run fill -45 201 52 -44 207 52 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -45 208 52 -44 208 52 minecraft:podzol
execute if score #zs room matches 23 run fill -45 201 53 -45 207 53 minecraft:mossy_stone_bricks
execute if score #zs room matches 23 run fill -45 208 53 -45 208 53 minecraft:podzol
execute if score #zs room matches 23 run fill -43 201 19 -43 207 23 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -43 208 19 -43 208 23 minecraft:podzol
execute if score #zs room matches 23 run fill -51 201 22 -50 207 23 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -51 208 22 -50 208 23 minecraft:podzol
execute if score #zs room matches 23 run fill -45 201 51 -45 207 51 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -45 208 51 -45 208 51 minecraft:podzol
execute if score #zs room matches 23 run fill -46 201 52 -46 207 52 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -46 208 52 -46 208 52 minecraft:podzol
execute if score #zs room matches 23 run fill -49 201 56 -44 207 58 minecraft:stone_bricks
execute if score #zs room matches 23 run fill -49 208 56 -44 208 58 minecraft:podzol
execute if score #zs room matches 23 positioned -55 201 15 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 23 positioned -54 201 52 run function rlk:room/prop/i_house_c_r1
execute if score #zs room matches 23 positioned -55 201 12 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 23 positioned -50 201 36 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 23 positioned -52 201 51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 23 positioned -52 201 58 run function rlk:room/prop/i_pillar
execute if score #zs room matches 23 positioned -57 201 44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 23 positioned -47 204 48 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 23 positioned -55 202 1 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 23 positioned -47 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -56 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -56 201 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -57 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -49 201 44 run function rlk:room/prop/i_flower
execute if score #zs room matches 23 positioned -53 201 19 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -55 201 56 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -56 202 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -58 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -57 201 43 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -58 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -53 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -51 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -59 202 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -53 202 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 23 positioned -45 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 23 positioned -52 201 21 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -44 203 19 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -43 204 56 run function rlk:room/prop/i_grass
execute if score #zs room matches 23 positioned -49 203 49 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -58 201 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -45 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -46 204 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -51 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -48 204 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 positioned -49 201 55 run function rlk:room/prop/i_petal
execute if score #zs room matches 23 run setblock -52 209 7 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -43 209 19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -45 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -43 208 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -54 208 43 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -48 209 56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -44 209 56 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -42 209 20 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -50 209 22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -42 209 23 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -51 209 23 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -42 208 32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -52 209 6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -43 209 21 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -45 209 51 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -45 209 57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -43 208 33 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -48 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -44 209 52 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -51 209 22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -42 208 31 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -46 209 52 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -45 209 53 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -43 209 20 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -45 209 56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -43 208 32 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -48 209 57 minecraft:short_grass keep
execute if score #zs room matches 23 run setblock -49 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -42 209 21 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -44 209 57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 23 run setblock -48 204 42 minecraft:dark_oak_fence[east=true,south=true] keep
execute if score #zs room matches 23 run setblock -48 204 43 minecraft:dark_oak_fence[south=true,north=true] keep
execute if score #zs room matches 23 run setblock -48 204 44 minecraft:dark_oak_fence[north=true] keep
execute if score #zs room matches 23 run setblock -47 204 42 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 23 run setblock -46 204 42 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 23 run setblock -45 204 42 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 23 run setblock -44 204 42 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 23 run setblock -43 204 42 minecraft:dark_oak_fence[east=true,west=true] keep
execute if score #zs room matches 23 run setblock -42 204 42 minecraft:dark_oak_fence[west=true] keep
return 24
