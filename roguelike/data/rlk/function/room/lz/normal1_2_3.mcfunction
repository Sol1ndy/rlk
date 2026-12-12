# 구역 건설 (normal1_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 17 200 33 18 200 34 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 1 -5 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill -4 200 1 0 200 3 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 12 200 26 15 200 28 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 1 200 22 5 200 24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 15 200 29 18 200 31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 210 6 -20 210 11 minecraft:andesite
execute if score #zs room matches 4 run fill -20 208 3 -20 210 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 203 4 -20 204 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 6 -20 205 8 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 202 9 -20 202 10 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 202 0 -11 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 204 0 -7 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 206 0 -14 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -8 205 0 -3 206 0 minecraft:andesite
execute if score #zs room matches 4 run fill -9 206 19 -8 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill -19 202 19 -18 202 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 203 19 -16 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 203 19 -6 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 206 19 -10 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 19 19 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 202 5 19 204 8 minecraft:tuff
execute if score #zs room matches 4 run fill 19 209 7 19 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 2 19 208 2 minecraft:granite
execute if score #zs room matches 4 run fill 5 201 0 9 203 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 6 205 0 11 205 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 205 0 13 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 6 203 0 11 205 0 minecraft:andesite
execute if score #zs room matches 4 run fill 15 206 0 17 209 0 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 26 0 210 26 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 21 0 204 25 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 207 20 0 208 25 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 21 0 210 23 minecraft:granite
execute if score #zs room matches 4 run fill 0 210 21 0 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 24 0 207 27 minecraft:andesite
execute if score #zs room matches 4 run fill 19 205 25 19 207 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 208 22 19 209 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 209 32 19 210 34 minecraft:andesite
execute if score #zs room matches 4 run fill 19 204 22 19 207 27 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 30 19 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 26 19 210 29 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 39 18 202 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 16 209 39 16 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 207 39 15 209 39 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 39 2 204 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -12 201 3 -10 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 4 3 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -8 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 5 0 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 7 -8 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 1 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 8 5 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 9 -12 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 9 -1 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 9 2 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 9 4 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 10 -3 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 10 -1 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 13 -11 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 13 -4 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 13 -1 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 16 10 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 17 1 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 17 9 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 17 15 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 18 2 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 18 8 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 18 12 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 18 16 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 19 7 201 19 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 19 11 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 19 17 201 21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 20 6 201 20 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 7 -9 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 7 -9 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 9 -10 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 9 -10 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 9 -8 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 9 -8 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 10 -5 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 10 -5 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 10 4 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 10 4 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 11 2 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 11 2 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 12 1 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 12 1 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 12 4 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 12 4 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 13 -10 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 13 -10 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 13 -6 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 13 -6 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 15 5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 15 5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 16 2 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 16 2 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 16 9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 16 9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 17 3 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 17 3 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 4 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 26 4 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 4 -12 201 4 minecraft:stone
execute if score #zs room matches 5 run fill -12 202 4 -12 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 4 -10 201 4 minecraft:stone
execute if score #zs room matches 5 run fill -10 202 4 -10 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 3 201 26 minecraft:stone
execute if score #zs room matches 5 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 5 201 26 minecraft:stone
execute if score #zs room matches 5 run fill 5 202 26 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 6 -16 202 8 minecraft:andesite
execute if score #zs room matches 5 run fill -16 203 6 -16 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -10 202 8 minecraft:andesite
execute if score #zs room matches 5 run fill -12 203 8 -10 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 12 3 202 16 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 12 3 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 13 2 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 13 2 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 15 4 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 15 4 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 16 5 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 16 5 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 17 6 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 17 6 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 202 27 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 27 4 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 5 -10 202 5 minecraft:stone
execute if score #zs room matches 5 run fill -16 203 5 -10 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 6 -10 202 7 minecraft:stone
execute if score #zs room matches 5 run fill -15 203 6 -10 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 8 -13 202 8 minecraft:stone
execute if score #zs room matches 5 run fill -15 203 8 -13 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 27 3 202 27 minecraft:stone
execute if score #zs room matches 5 run fill 3 203 27 3 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 27 5 202 27 minecraft:stone
execute if score #zs room matches 5 run fill 5 203 27 5 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 5 203 29 minecraft:andesite
execute if score #zs room matches 5 run fill 3 204 28 5 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 30 8 203 33 minecraft:andesite
execute if score #zs room matches 5 run fill 6 204 30 8 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 28 9 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 6 204 28 9 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 30 5 203 33 minecraft:stone
execute if score #zs room matches 5 run fill 3 204 30 5 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 30 9 203 33 minecraft:stone
execute if score #zs room matches 5 run fill 9 204 30 9 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 38 18 206 38 minecraft:stone
execute if score #zs room matches 5 run fill 16 207 38 18 207 38 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 8 2 207 8 minecraft:andesite
execute if score #zs room matches 5 run fill 2 208 8 2 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 36 12 207 36 minecraft:andesite
execute if score #zs room matches 5 run fill 12 208 36 12 208 36 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 7 -19 207 11 minecraft:stone
execute if score #zs room matches 5 run fill -19 208 7 -19 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 7 3 207 9 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 7 3 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 8 4 207 8 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 8 4 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 34 12 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 34 12 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 35 11 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 35 11 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 35 13 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 13 208 35 13 208 35 minecraft:podzol
execute if score #zs room matches 5 positioned 18 201 18 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned 6 201 26 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned 1 201 29 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned 12 201 26 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 4 201 36 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned 13 202 18 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 5 201 22 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned 16 201 5 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned -5 201 15 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 8 201 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -10 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 6 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 8 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -17 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -10 202 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -9 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -16 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -3 201 4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -9 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 8 201 12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 13 201 7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -12 202 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -8 203 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 3 205 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -6 202 14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 11 201 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 5 202 8 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 10 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 14 201 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -1 202 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 4 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 15 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -10 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock -19 209 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -19 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 2 209 8 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 3 209 7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 4 209 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 13 209 35 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 16 208 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 17 208 38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 18 208 38 minecraft:short_grass keep
execute if score #zs room matches 6 positioned 14 201 32 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned 16 201 35 run function rlk:room/prop/p_oak
return 6
