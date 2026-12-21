# 구역 건설 (first11_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 56 200 40 58 200 42 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 43 200 55 46 200 56 minecraft:gravel
execute if score #zs room matches 4 run fill 30 200 33 34 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 52 200 30 53 200 33 minecraft:gravel
execute if score #zs room matches 4 run fill 48 200 41 49 200 44 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 55 200 29 58 200 32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 47 200 26 49 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 205 23 20 207 25 minecraft:andesite
execute if score #zs room matches 4 run fill 20 209 35 20 210 35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 205 36 20 208 36 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 207 24 20 209 29 minecraft:andesite
execute if score #zs room matches 4 run fill 20 202 20 20 204 25 minecraft:andesite
execute if score #zs room matches 4 run fill 38 209 20 38 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 201 20 22 201 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 35 207 20 39 208 20 minecraft:granite
execute if score #zs room matches 4 run fill 29 205 20 33 207 20 minecraft:granite
execute if score #zs room matches 4 run fill 29 210 39 31 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 26 201 39 31 202 39 minecraft:andesite
execute if score #zs room matches 4 run fill 59 204 28 59 205 32 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 209 27 59 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 34 59 208 35 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 210 20 59 210 21 minecraft:andesite
execute if score #zs room matches 4 run fill 59 209 34 59 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 201 32 59 201 34 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 45 210 20 46 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 49 207 20 49 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 53 202 20 55 204 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 203 50 40 206 55 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 40 209 50 40 210 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 209 48 40 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 40 201 46 40 201 48 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 207 54 59 209 55 minecraft:tuff
execute if score #zs room matches 4 run fill 59 203 54 59 204 58 minecraft:moss_block
execute if score #zs room matches 4 run fill 59 210 55 59 210 57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 204 59 58 207 59 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 44 209 59 44 210 59 minecraft:andesite
execute if score #zs room matches 4 run fill 47 209 59 51 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 5 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 22 201 21 32 201 22 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 21 54 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 22 21 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 22 33 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 22 53 201 24 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 23 28 201 23 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 23 32 201 25 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 24 28 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 25 30 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 26 31 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 26 58 201 26 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 29 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 27 41 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 58 201 27 58 201 27 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 28 40 201 28 minecraft:podzol
execute if score #zs room matches 5 run fill 42 201 28 42 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 29 39 201 29 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 30 38 201 33 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 31 37 201 31 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 33 39 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 34 41 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 43 201 34 43 201 34 minecraft:podzol
execute if score #zs room matches 5 run fill 41 201 35 41 201 35 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 44 58 201 54 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 45 55 201 53 minecraft:podzol
execute if score #zs room matches 5 run fill 54 201 46 54 201 55 minecraft:podzol
execute if score #zs room matches 5 run fill 53 201 47 53 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 49 201 50 52 201 56 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 51 48 201 51 minecraft:podzol
execute if score #zs room matches 5 run fill 55 201 21 58 201 25 minecraft:dirt
execute if score #zs room matches 5 run fill 55 202 21 58 202 25 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 27 30 201 28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 27 30 202 28 minecraft:podzol
execute if score #zs room matches 5 run fill 40 201 29 41 201 33 minecraft:dirt
execute if score #zs room matches 5 run fill 40 202 29 41 202 33 minecraft:podzol
execute if score #zs room matches 5 run fill 39 201 30 39 201 32 minecraft:dirt
execute if score #zs room matches 5 run fill 39 202 30 39 202 32 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 29 30 201 29 minecraft:stone
execute if score #zs room matches 5 run fill 30 202 29 30 202 29 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 27 31 202 27 minecraft:andesite
execute if score #zs room matches 5 run fill 31 203 27 31 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 28 31 202 28 minecraft:dirt
execute if score #zs room matches 5 run fill 31 203 28 31 203 28 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 29 31 202 29 minecraft:stone
execute if score #zs room matches 5 run fill 31 203 29 31 203 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 26 32 203 27 minecraft:andesite
execute if score #zs room matches 5 run fill 32 204 26 32 204 27 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 26 38 203 29 minecraft:andesite
execute if score #zs room matches 5 run fill 36 204 26 38 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 26 35 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 33 204 26 35 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 28 32 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 32 204 28 32 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 48 52 205 48 minecraft:andesite
execute if score #zs room matches 5 run fill 51 206 48 52 206 48 minecraft:podzol
execute if score #zs room matches 5 run fill 51 201 47 52 205 47 minecraft:stone
execute if score #zs room matches 5 run fill 51 206 47 52 206 47 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 21 38 207 23 minecraft:andesite
execute if score #zs room matches 5 run fill 36 208 21 38 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:andesite
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 24 47 207 24 minecraft:andesite
execute if score #zs room matches 5 run fill 47 208 24 47 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 23 30 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 23 30 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 47 201 23 48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 47 208 23 48 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 24 29 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 24 29 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 48 201 24 48 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 48 208 24 48 208 24 minecraft:podzol
execute if score #zs room matches 5 positioned 44 201 44 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned 49 201 21 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 27 202 26 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 49 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 43 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 31 201 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 47 201 36 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 33 205 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 52 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 32 201 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 45 201 32 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 41 201 45 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 50 201 30 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 53 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 56 201 42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 53 202 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 58 202 50 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 43 201 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 56 202 48 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 41 203 31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock 29 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 30 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 209 24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 36 209 21 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 36 209 22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 36 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 37 209 21 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 37 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 47 209 23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 47 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 48 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 52 207 48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 46 201 46 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned 52 201 35 run function rlk:room/prop/p_birch
return 6
