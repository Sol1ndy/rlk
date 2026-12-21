# 구역 건설 (levelup7_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -1 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -1 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 208 39 minecraft:air
execute if score #zs room matches 3 run fill 0 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 0 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 14 200 36 18 200 38 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 200 56 -8 200 58 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 14 200 42 18 200 44 minecraft:gravel
execute if score #zs room matches 5 run fill -4 200 34 -1 200 37 minecraft:gravel
execute if score #zs room matches 5 run fill -18 200 31 -14 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -9 200 56 -7 200 58 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -4 200 41 -1 200 44 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -2 200 30 -1 200 33 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -5 200 32 -3 200 34 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 209 32 -20 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 206 23 -20 207 28 minecraft:andesite
execute if score #zs room matches 5 run fill -20 210 37 -20 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 29 -20 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 209 20 -18 210 20 minecraft:andesite
execute if score #zs room matches 5 run fill -10 201 20 -10 201 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -11 209 20 -10 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 201 50 -20 201 52 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 203 46 -20 204 51 minecraft:granite
execute if score #zs room matches 5 run fill -20 209 53 -20 210 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 205 51 -20 206 55 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -7 203 59 -2 206 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -5 209 59 -3 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 204 59 -1 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -6 209 59 -3 209 59 minecraft:moss_block
execute if score #zs room matches 5 run fill -12 204 59 -12 205 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 202 25 19 204 30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 19 206 30 19 208 30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 19 208 35 19 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 19 202 33 19 202 33 minecraft:andesite
execute if score #zs room matches 5 run fill 19 210 31 19 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 7 202 20 8 204 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 3 203 20 8 206 20 minecraft:tuff
execute if score #zs room matches 5 run fill 10 210 20 12 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 13 208 20 18 210 20 minecraft:moss_block
execute if score #zs room matches 5 run fill 12 203 20 15 204 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 41 19 210 46 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 201 57 19 202 57 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 56 19 210 57 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 203 47 19 203 51 minecraft:cobblestone
execute if score #zs room matches 5 run fill 4 202 59 9 205 59 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 5 202 59 10 204 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 201 59 10 202 59 minecraft:moss_block
execute if score #zs room matches 5 run fill 10 201 59 11 201 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 5 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 59 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 40 -1 210 58 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 21 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 40 18 210 58 minecraft:air
execute if score #zs room matches 5 run fill 3 201 24 3 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 26 -8 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 26 2 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 10 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 27 -10 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 27 -7 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 27 10 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 28 -8 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 29 4 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 29 9 201 30 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 30 7 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 32 -9 201 32 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 42 12 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 43 -5 201 43 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 43 9 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 43 13 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 44 -5 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 44 5 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 44 8 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 44 10 201 44 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 45 -11 201 49 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 45 0 201 45 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 45 11 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 46 0 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 49 12 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 50 -10 201 50 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 50 -4 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 51 -5 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 52 -14 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 52 0 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 53 -13 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 56 -15 201 58 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 27 -9 201 31 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 27 -9 202 31 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 8 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 27 8 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 29 7 201 29 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 29 7 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 44 -6 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 44 -6 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 44 12 201 44 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 44 12 202 44 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 45 -5 201 45 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 45 -5 202 45 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 45 12 201 48 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 45 12 202 48 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 46 -10 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 46 -10 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 46 -4 201 49 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 46 -4 202 49 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 49 -9 201 50 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 49 -9 202 50 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 49 -5 201 50 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 49 -5 202 50 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 50 -6 201 50 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 50 -6 202 50 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 45 -6 202 47 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 45 -6 203 47 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 46 -9 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill -9 203 46 -9 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 46 -5 202 48 minecraft:dirt
execute if score #zs room matches 5 run fill -5 203 46 -5 203 48 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 48 -6 202 49 minecraft:dirt
execute if score #zs room matches 5 run fill -6 203 48 -6 203 49 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 24 -4 207 25 minecraft:andesite
execute if score #zs room matches 5 run fill -5 208 24 -4 208 25 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 48 -7 207 49 minecraft:andesite
execute if score #zs room matches 5 run fill -8 208 48 -7 208 49 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 43 -8 207 44 minecraft:stone
execute if score #zs room matches 5 run fill -9 208 43 -8 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 44 -10 207 45 minecraft:stone
execute if score #zs room matches 5 run fill -10 208 44 -10 208 45 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 45 -9 207 45 minecraft:stone
execute if score #zs room matches 5 run fill -9 208 45 -9 208 45 minecraft:podzol
execute if score #zs room matches 5 run fill -16 186 20 -12 199 30 minecraft:stone
execute if score #zs room matches 5 run fill -16 186 32 -12 199 40 minecraft:stone
execute if score #zs room matches 5 run fill 15 186 39 19 199 50 minecraft:stone
execute if score #zs room matches 6 run fill 2 186 46 9 199 53 minecraft:stone
execute if score #zs room matches 7 run fill -15 186 21 -13 186 29 minecraft:dirt
execute if score #zs room matches 8 run fill -15 187 21 -13 188 29 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 21 -13 201 29 minecraft:air
execute if score #zs room matches 9 run fill -15 186 33 -13 186 39 minecraft:dirt
execute if score #zs room matches 9 run fill -15 187 33 -13 188 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -15 189 33 -13 201 39 minecraft:air
execute if score #zs room matches 9 run fill 16 186 40 18 186 49 minecraft:dirt
execute if score #zs room matches 9 run fill 16 187 40 18 188 49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 16 189 40 18 201 49 minecraft:air
execute if score #zs room matches 10 run fill 3 186 47 8 186 52 minecraft:dirt
execute if score #zs room matches 10 run fill 3 187 47 8 188 52 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 3 189 47 8 201 52 minecraft:air
execute if score #zs room matches 10 positioned -1 201 54 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 0 201 35 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -6 201 30 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -2 201 56 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned -3 201 31 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned -13 201 48 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 10 positioned 10 201 30 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -9 201 23 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned 6 201 40 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned 9 201 52 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned -3 202 48 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 11 201 34 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -12 201 24 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -9 201 39 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned -4 201 58 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 12 201 38 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 15 201 39 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned 8 201 35 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned 14 201 31 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 3 201 51 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -7 201 36 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -5 201 58 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -8 202 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -9 201 41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -10 203 48 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -3 201 39 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 2 201 41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 11 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -1 201 25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 2 201 47 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 0 201 23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -17 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 201 34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -8 204 47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 6 203 27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -1 202 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -17 201 52 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -1 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -1 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 2 201 56 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -16 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 17 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 16 201 58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 11 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -14 201 39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -10 201 39 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -14 201 40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -10 209 44 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -10 209 45 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 209 43 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -9 209 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 209 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -8 209 44 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -7 209 48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -4 209 25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 2 201 55 run function rlk:room/prop/p_oak
return 11
