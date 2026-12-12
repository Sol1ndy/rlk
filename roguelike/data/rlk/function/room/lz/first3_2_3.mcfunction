# 구역 건설 (first3_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 24 -14 200 26 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 5 200 5 7 200 8 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 8 200 7 9 200 8 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 20 -20 208 21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 206 26 -20 209 29 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 206 28 -20 206 31 minecraft:tuff
execute if score #zs room matches 4 run fill -20 208 24 -20 210 24 minecraft:andesite
execute if score #zs room matches 4 run fill -20 202 39 -20 204 39 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 32 -20 203 33 minecraft:andesite
execute if score #zs room matches 4 run fill -8 204 20 -3 204 20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 203 20 -17 206 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -5 208 20 -1 209 20 minecraft:andesite
execute if score #zs room matches 4 run fill -13 204 20 -8 207 20 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 203 39 -9 206 39 minecraft:moss_block
execute if score #zs room matches 4 run fill -2 210 39 -2 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill -13 202 39 -8 205 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -4 208 39 -1 210 39 minecraft:granite
execute if score #zs room matches 4 run fill -16 209 39 -16 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill 0 202 12 0 204 14 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 1 0 210 4 minecraft:andesite
execute if score #zs room matches 4 run fill 0 204 12 0 206 15 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 202 1 0 205 6 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 10 0 210 12 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 203 7 19 203 7 minecraft:tuff
execute if score #zs room matches 4 run fill 19 208 2 19 210 5 minecraft:andesite
execute if score #zs room matches 4 run fill 19 202 15 19 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 0 3 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 0 4 204 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 207 0 3 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill 6 204 0 10 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill 3 203 0 8 204 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 208 36 19 210 39 minecraft:granite
execute if score #zs room matches 4 run fill 19 202 35 19 204 38 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 27 19 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 34 19 210 37 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 203 27 19 203 28 minecraft:granite
execute if score #zs room matches 4 run fill 19 201 28 19 201 30 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 206 39 8 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 2 208 39 5 210 39 minecraft:granite
execute if score #zs room matches 4 run fill 2 201 39 7 203 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 15 201 1 15 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 8 14 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 8 18 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 9 11 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 10 17 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 26 17 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 27 18 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 28 15 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 31 5 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -5 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 32 4 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 33 -4 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 33 18 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 34 -3 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 34 3 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 34 17 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 35 13 201 36 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 37 12 201 37 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 38 12 201 38 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 1 18 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 1 18 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 7 18 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 7 18 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 28 18 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 28 18 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 28 -6 206 29 minecraft:andesite
execute if score #zs room matches 5 run fill -6 207 28 -6 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 28 -7 206 29 minecraft:stone
execute if score #zs room matches 5 run fill -7 207 28 -7 207 29 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 23 12 207 24 minecraft:andesite
execute if score #zs room matches 5 run fill 12 208 23 12 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 38 7 207 38 minecraft:andesite
execute if score #zs room matches 5 run fill 6 208 38 7 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 23 11 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 23 11 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 38 5 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 38 5 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 12 186 12 19 199 20 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 20 -12 199 25 minecraft:stone
execute if score #zs room matches 6 run fill -18 186 27 -12 199 33 minecraft:stone
execute if score #zs room matches 7 run fill -20 186 34 -10 199 39 minecraft:stone
execute if score #zs room matches 8 run fill 13 186 13 18 186 19 minecraft:dirt
execute if score #zs room matches 8 run fill 13 187 13 18 188 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 8 run fill -17 186 21 -13 186 24 minecraft:dirt
execute if score #zs room matches 8 run fill -17 187 21 -13 188 24 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 8 run fill -17 186 28 -13 186 32 minecraft:dirt
execute if score #zs room matches 8 run fill -17 187 28 -13 188 32 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 9 run fill -19 186 35 -11 186 38 minecraft:dirt
execute if score #zs room matches 9 run fill -19 187 35 -11 188 38 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 9 positioned 8 201 14 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 1 201 35 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 9 201 5 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned -19 201 21 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 7 201 11 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned -4 201 21 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -4 201 30 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 7 201 1 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned 10 201 3 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned 8 201 18 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 9 positioned 12 201 6 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned 6 201 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -8 201 31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 12 202 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 14 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 13 201 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 16 201 37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 14 202 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 5 202 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 11 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 0 201 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 5 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 6 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 6 201 19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -7 202 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 18 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 5 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 10 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -6 202 36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -17 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned 8 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 12 201 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 1 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -1 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -14 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 16 203 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -7 208 28 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -7 208 29 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -6 208 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 3 209 38 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 4 209 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 6 209 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 11 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 12 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 12 209 24 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -8 201 24 run function rlk:room/prop/p_oak
return 10
