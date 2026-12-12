# 구역 건설 (normal15_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 24 200 13 28 200 14 minecraft:gravel
execute if score #zs room matches 4 run fill 25 200 -12 28 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill 29 200 1 30 200 2 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 40 200 -5 43 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 37 200 -6 41 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 38 200 -6 41 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 28 200 -2 32 200 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 32 200 -7 35 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 201 -16 20 202 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 204 -10 20 206 -7 minecraft:andesite
execute if score #zs room matches 4 run fill 20 203 -8 20 205 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 26 202 -20 31 204 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 32 201 -20 36 201 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 208 -20 27 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 34 206 -20 34 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 21 206 -20 23 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 205 4 20 205 5 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 13 20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 203 1 20 205 6 minecraft:moss_block
execute if score #zs room matches 4 run fill 39 206 10 39 206 13 minecraft:granite
execute if score #zs room matches 4 run fill 39 210 6 39 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 4 39 202 5 minecraft:andesite
execute if score #zs room matches 4 run fill 39 209 9 39 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 201 13 39 201 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 201 8 39 202 13 minecraft:andesite
execute if score #zs room matches 4 run fill 29 206 19 32 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 34 201 19 35 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 24 210 19 24 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 34 202 19 39 204 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 21 203 19 26 206 19 minecraft:andesite
execute if score #zs room matches 4 run fill 37 201 19 37 203 19 minecraft:andesite
execute if score #zs room matches 4 run fill 59 209 -11 59 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 209 -14 59 210 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 204 -3 59 205 -3 minecraft:andesite
execute if score #zs room matches 4 run fill 59 207 -11 59 210 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 48 202 -20 53 205 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 55 210 -20 59 210 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 47 209 -20 48 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 205 -20 41 208 -20 minecraft:granite
execute if score #zs room matches 4 run fill 50 205 -20 53 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 51 207 -1 56 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 53 206 -1 54 207 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 47 206 -1 50 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 45 208 -1 50 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 204 -1 45 204 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 33 201 -19 34 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 -19 42 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 31 201 -18 33 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 -18 43 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -18 52 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -17 33 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -17 46 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -17 53 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -16 30 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -16 45 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -16 54 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -15 32 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -15 34 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 44 201 -15 44 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -15 54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -14 37 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -13 38 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 -13 42 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -12 41 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -11 40 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -10 45 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -10 53 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -9 46 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -9 52 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -9 55 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -8 49 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -8 56 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -7 48 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -7 57 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -6 47 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -5 46 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 6 38 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 7 35 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 8 34 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -19 41 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -19 41 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -18 35 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -18 35 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 -18 42 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 41 202 -18 42 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -17 51 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -17 51 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -16 48 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -16 48 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -16 52 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -16 52 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -15 37 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 35 202 -15 37 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -15 46 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -15 46 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -15 53 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -15 53 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -14 38 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -14 38 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 -13 45 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 45 202 -13 45 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 -13 53 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 53 202 -13 53 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -12 40 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 -12 40 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -12 46 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 46 202 -12 46 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -12 52 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -12 52 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -10 48 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -10 48 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -10 51 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -10 51 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -9 49 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 -9 49 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -8 54 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 -8 54 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -7 49 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 49 202 -7 49 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -7 55 201 -5 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 -7 55 202 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 -6 48 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 48 202 -6 48 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -6 50 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 50 202 -6 50 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -6 54 201 -6 minecraft:dirt
execute if score #zs room matches 5 run fill 54 202 -6 54 202 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 -6 56 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 56 202 -6 56 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -5 47 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 47 202 -5 47 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 -5 57 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 57 202 -5 57 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -18 40 202 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 36 203 -18 40 203 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -16 49 202 -10 minecraft:dirt
execute if score #zs room matches 5 run fill 49 203 -16 49 203 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -15 40 202 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 38 203 -15 40 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 -15 48 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 47 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -15 51 202 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 50 203 -15 51 203 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 -14 40 202 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 39 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 46 201 -13 46 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 46 203 -13 46 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 -13 52 202 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 52 203 -13 52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 -6 53 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 51 203 -6 53 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 50 201 -5 50 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 50 203 -5 50 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 -5 54 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 54 203 -5 54 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 -4 49 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 49 203 -4 49 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 -4 55 202 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 55 203 -4 55 203 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -17 32 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 31 207 -17 32 207 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -2 22 207 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 21 208 -2 22 208 -1 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 0 22 207 2 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 0 22 208 2 minecraft:podzol
execute if score #zs room matches 5 positioned 33 201 -2 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned 35 201 16 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned 49 204 -14 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 29 201 -5 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 45 203 -11 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned 38 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 34 201 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 38 202 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 26 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 37 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 56 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 25 201 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 27 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 27 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 38 202 7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 44 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 30 201 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 26 201 11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 56 202 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 33 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 25 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 22 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 22 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 26 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 34 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock 21 209 -2 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 21 209 -1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 21 209 1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 21 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 22 209 1 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 31 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 208 -16 minecraft:short_grass keep
return 6
