# 구역 건설 (first10_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 2 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 56 200 53 57 200 55 minecraft:moss_block
execute if score #zs room matches 3 run fill 52 200 41 53 200 43 minecraft:gravel
execute if score #zs room matches 3 run fill 46 200 38 48 200 41 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 40 204 20 40 204 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 203 31 40 203 35 minecraft:andesite
execute if score #zs room matches 3 run fill 40 201 25 40 203 26 minecraft:granite
execute if score #zs room matches 3 run fill 59 206 31 59 208 34 minecraft:andesite
execute if score #zs room matches 3 run fill 59 210 21 59 210 22 minecraft:tuff
execute if score #zs room matches 3 run fill 44 209 20 49 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 52 201 20 57 202 20 minecraft:tuff
execute if score #zs room matches 3 run fill 50 209 20 52 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 40 206 20 41 206 20 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 203 42 40 206 44 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 202 41 40 202 41 minecraft:moss_block
execute if score #zs room matches 3 run fill 40 201 40 40 203 42 minecraft:andesite
execute if score #zs room matches 3 run fill 40 202 50 40 204 54 minecraft:tuff
execute if score #zs room matches 3 run fill 59 209 49 59 210 53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 49 59 210 49 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 210 46 59 210 51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 48 210 59 52 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 53 207 59 54 210 59 minecraft:cobblestone
execute if score #zs room matches 3 run fill 52 206 59 52 207 59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 42 204 59 46 207 59 minecraft:andesite
execute if score #zs room matches 3 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 3 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 3 run fill 55 201 31 58 201 36 minecraft:podzol
execute if score #zs room matches 3 run fill 54 201 32 54 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 33 53 201 35 minecraft:podzol
execute if score #zs room matches 3 run fill 58 201 37 58 201 39 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 48 48 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill 49 201 49 49 201 51 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 51 51 201 52 minecraft:podzol
execute if score #zs room matches 3 run fill 46 201 52 46 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 53 51 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 45 201 56 45 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 56 50 201 57 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 57 49 201 58 minecraft:podzol
execute if score #zs room matches 3 run fill 47 201 52 49 201 56 minecraft:dirt
execute if score #zs room matches 3 run fill 47 202 52 49 202 56 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 53 50 201 55 minecraft:dirt
execute if score #zs room matches 3 run fill 50 202 53 50 202 55 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 48 54 205 48 minecraft:andesite
execute if score #zs room matches 3 run fill 52 206 48 54 206 48 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 49 53 205 49 minecraft:andesite
execute if score #zs room matches 3 run fill 52 206 49 53 206 49 minecraft:podzol
execute if score #zs room matches 3 run fill 51 201 30 51 205 32 minecraft:stone
execute if score #zs room matches 3 run fill 51 206 30 51 206 32 minecraft:podzol
execute if score #zs room matches 3 run fill 50 201 31 50 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 50 206 31 50 206 31 minecraft:podzol
execute if score #zs room matches 3 run fill 52 201 31 52 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 52 206 31 52 206 31 minecraft:podzol
execute if score #zs room matches 3 run fill 53 201 47 54 205 47 minecraft:stone
execute if score #zs room matches 3 run fill 53 206 47 54 206 47 minecraft:podzol
execute if score #zs room matches 3 run fill 42 201 24 42 206 27 minecraft:andesite
execute if score #zs room matches 3 run fill 42 207 24 42 207 27 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 26 41 206 27 minecraft:andesite
execute if score #zs room matches 3 run fill 41 207 26 41 207 27 minecraft:podzol
execute if score #zs room matches 3 run fill 41 201 24 41 206 25 minecraft:stone
execute if score #zs room matches 3 run fill 41 207 24 41 207 25 minecraft:podzol
execute if score #zs room matches 3 positioned 51 201 24 run function rlk:room/prop/p_lantern
execute if score #zs room matches 3 positioned 49 202 49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned 55 201 52 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 3 positioned 41 201 44 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 55 202 34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 48 201 30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 43 201 44 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 51 201 44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 42 201 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 49 203 56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 49 201 44 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 49 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 48 201 25 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 55 201 39 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 44 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 53 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 44 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 44 201 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 43 201 49 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 run setblock 41 208 27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 42 208 24 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 42 208 26 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 42 208 27 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 51 207 30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 51 207 31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 52 207 31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 52 207 49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock 54 207 47 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock 54 207 48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 positioned 45 201 32 run function rlk:room/prop/p_oak
execute if score #zs room matches 4 positioned 44 201 35 run function rlk:room/prop/p_shrub_tree
return 4
