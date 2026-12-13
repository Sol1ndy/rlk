# 구역 건설 (first8_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 0 -2 208 19 minecraft:air
execute if score #zs room matches 4 run fill -20 209 0 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 5 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -9 200 -16 -7 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -17 200 18 -15 200 20 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -13 200 0 -12 200 3 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 200 4 -5 200 6 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -8 200 23 -7 200 26 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 5 -11 200 7 minecraft:gravel
execute if score #zs room matches 5 run fill -5 200 3 -4 200 4 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 200 13 -37 200 16 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 200 3 -6 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 206 14 -40 206 16 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 13 -40 203 13 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 9 -40 210 13 minecraft:andesite
execute if score #zs room matches 5 run fill -40 202 11 -40 203 11 minecraft:andesite
execute if score #zs room matches 5 run fill -40 208 12 -40 210 15 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 204 0 -40 206 0 minecraft:andesite
execute if score #zs room matches 5 run fill -30 202 0 -25 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill -30 202 0 -27 202 0 minecraft:granite
execute if score #zs room matches 5 run fill -31 202 0 -28 203 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -38 204 19 -38 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 208 19 -31 210 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -26 208 19 -21 209 19 minecraft:andesite
execute if score #zs room matches 5 run fill -20 206 -11 -20 207 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -20 209 -9 -20 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 -8 -20 206 -8 minecraft:andesite
execute if score #zs room matches 5 run fill -20 202 -13 -20 205 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -1 205 -19 -1 206 -16 minecraft:granite
execute if score #zs room matches 5 run fill -1 202 -11 -1 205 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 209 -13 -1 210 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 209 -11 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 210 -7 -1 210 -3 minecraft:andesite
execute if score #zs room matches 5 run fill -1 203 -17 -1 206 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill -8 205 -20 -6 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -5 203 -20 -2 206 -20 minecraft:andesite
execute if score #zs room matches 6 run fill -11 208 -20 -8 209 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -13 204 -20 -9 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -15 210 -20 -11 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 210 9 -1 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 209 17 -1 209 18 minecraft:granite
execute if score #zs room matches 6 run fill -1 201 1 -1 204 1 minecraft:andesite
execute if score #zs room matches 6 run fill -20 202 28 -20 203 33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 204 36 -20 206 36 minecraft:moss_block
execute if score #zs room matches 6 run fill -20 203 34 -20 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 204 30 -20 207 35 minecraft:andesite
execute if score #zs room matches 6 run fill -1 210 27 -1 210 30 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -1 209 27 -1 210 29 minecraft:moss_block
execute if score #zs room matches 6 run fill -1 210 28 -1 210 30 minecraft:tuff
execute if score #zs room matches 6 run fill -6 205 39 -4 206 39 minecraft:moss_block
execute if score #zs room matches 6 run fill -8 203 39 -7 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -10 207 39 -10 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -3 201 39 -1 203 39 minecraft:granite
execute if score #zs room matches 6 run fill -7 208 39 -4 208 39 minecraft:tuff
execute if score #zs room matches 6 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 6 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 0 -2 210 19 minecraft:air
execute if score #zs room matches 6 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 6 run fill -4 201 -19 -4 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -15 -2 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -14 -5 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 0 -17 201 0 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 3 -29 201 5 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 6 -31 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 7 -34 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 7 -29 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 9 -36 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 9 -28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 10 -25 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 11 -23 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 11 -2 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 12 -25 201 12 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 12 -22 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 13 -30 201 13 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 14 -23 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 14 -21 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 14 -3 201 14 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 15 -32 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 16 -10 201 17 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 17 -9 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 18 -31 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 18 -10 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 19 -2 201 19 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 20 -11 201 30 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 21 -14 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 21 -10 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 22 -16 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 24 -17 201 26 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 27 -8 201 28 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 29 -17 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 29 -9 201 29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 30 -16 201 32 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 31 -15 201 33 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 33 -6 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 35 -17 201 35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 5 -28 201 5 minecraft:andesite
execute if score #zs room matches 6 run fill -28 202 5 -28 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -19 -2 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 -19 -2 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -1 -18 201 -1 minecraft:dirt
execute if score #zs room matches 6 run fill -19 202 -1 -18 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 4 -28 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 4 -28 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 12 -26 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 12 -26 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 13 -29 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 13 -29 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 13 -25 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 13 -25 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 14 -30 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 14 -30 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 14 -24 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -24 202 14 -24 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 14 -2 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 14 -2 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 15 -31 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -31 202 15 -31 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 15 -23 201 17 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 15 -23 202 17 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 15 -3 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -5 202 15 -3 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 6 run fill -9 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 17 -6 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 17 -6 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 18 -28 201 18 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 18 -28 202 18 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 34 -7 201 34 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 34 -7 202 34 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -1 -17 201 -1 minecraft:stone
execute if score #zs room matches 6 run fill -17 202 -1 -17 202 -1 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 3 -28 201 3 minecraft:stone
execute if score #zs room matches 6 run fill -28 202 3 -28 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 33 -7 201 33 minecraft:stone
execute if score #zs room matches 6 run fill -7 202 33 -7 202 33 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 35 -7 201 35 minecraft:stone
execute if score #zs room matches 6 run fill -7 202 35 -7 202 35 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 -7 -16 202 -5 minecraft:andesite
execute if score #zs room matches 6 run fill -19 203 -7 -16 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -6 -15 202 -5 minecraft:andesite
execute if score #zs room matches 6 run fill -15 203 -6 -15 203 -5 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 2 -25 202 3 minecraft:andesite
execute if score #zs room matches 7 run fill -27 203 2 -25 203 3 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 6 -23 202 6 minecraft:andesite
execute if score #zs room matches 7 run fill -24 203 6 -23 203 6 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 32 -10 202 33 minecraft:andesite
execute if score #zs room matches 7 run fill -12 203 32 -10 203 33 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 -7 -15 202 -7 minecraft:stone
execute if score #zs room matches 7 run fill -15 203 -7 -15 203 -7 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 -4 -15 202 -2 minecraft:stone
execute if score #zs room matches 7 run fill -19 203 -4 -15 203 -2 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 1 -23 202 1 minecraft:stone
execute if score #zs room matches 7 run fill -27 203 1 -23 203 1 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 2 -23 202 5 minecraft:stone
execute if score #zs room matches 7 run fill -24 203 2 -23 203 5 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 4 -25 202 6 minecraft:stone
execute if score #zs room matches 7 run fill -27 203 4 -25 203 6 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 32 -8 202 35 minecraft:stone
execute if score #zs room matches 7 run fill -9 203 32 -8 203 35 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 34 -10 202 35 minecraft:stone
execute if score #zs room matches 7 run fill -12 203 34 -10 203 35 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 3 -10 205 3 minecraft:andesite
execute if score #zs room matches 7 run fill -11 206 3 -10 206 3 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 4 -10 205 4 minecraft:stone
execute if score #zs room matches 7 run fill -11 206 4 -10 206 4 minecraft:podzol
execute if score #zs room matches 7 run fill -2 201 -6 -2 206 -5 minecraft:andesite
execute if score #zs room matches 7 run fill -2 207 -6 -2 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 29 -6 206 30 minecraft:andesite
execute if score #zs room matches 7 run fill -6 207 29 -6 207 30 minecraft:podzol
execute if score #zs room matches 7 run fill -6 201 -10 -5 206 -9 minecraft:stone
execute if score #zs room matches 7 run fill -6 207 -10 -5 207 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -2 201 -4 -2 206 -3 minecraft:stone
execute if score #zs room matches 7 run fill -2 207 -4 -2 207 -3 minecraft:podzol
execute if score #zs room matches 7 run fill -7 201 29 -7 206 30 minecraft:stone
execute if score #zs room matches 7 run fill -7 207 29 -7 207 30 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -13 -10 207 -13 minecraft:andesite
execute if score #zs room matches 7 run fill -11 208 -13 -10 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -18 201 30 -18 207 31 minecraft:andesite
execute if score #zs room matches 7 run fill -18 208 30 -18 208 31 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -12 -10 207 -12 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -12 -10 208 -12 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -11 -11 207 -11 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -11 -11 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 4 -16 207 5 minecraft:stone
execute if score #zs room matches 7 run fill -17 208 4 -16 208 5 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 18 -23 207 18 minecraft:stone
execute if score #zs room matches 7 run fill -27 208 18 -23 208 18 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 30 -19 207 35 minecraft:stone
execute if score #zs room matches 7 run fill -19 208 30 -19 208 35 minecraft:podzol
execute if score #zs room matches 7 run fill -18 201 32 -18 207 35 minecraft:stone
execute if score #zs room matches 7 run fill -18 208 32 -18 208 35 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 33 -16 207 34 minecraft:stone
execute if score #zs room matches 7 run fill -17 208 33 -16 208 34 minecraft:podzol
execute if score #zs room matches 7 positioned -20 201 9 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned -35 202 12 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned -8 201 22 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -25 203 14 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -6 201 -5 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned -14 202 27 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -5 201 35 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -31 202 11 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned -11 202 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -11 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -38 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -17 204 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 202 22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -19 201 27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -15 202 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -6 201 23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -10 201 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -9 201 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -29 202 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -5 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -4 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -26 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -19 204 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -38 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -20 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -9 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -9 204 33 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -9 201 36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -8 204 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -18 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -16 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -2 201 38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -19 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -25 204 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -17 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -26 209 18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -25 209 18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -24 209 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -23 209 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -19 209 32 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -19 209 33 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -19 209 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -19 209 35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -18 209 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -18 209 31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -18 209 33 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -18 209 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -18 209 35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -17 209 5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -17 209 34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -16 209 5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -16 209 33 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -16 209 34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -12 209 -11 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -12 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -10 209 -13 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 207 3 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 207 4 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -7 208 29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -7 208 30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -6 208 29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -6 208 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 208 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 208 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 208 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -2 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -4 201 2 run function rlk:room/prop/p_oak
return 8
