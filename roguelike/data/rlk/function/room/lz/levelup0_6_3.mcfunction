# 구역 건설 (levelup0_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 35 200 33 39 200 35 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 35 200 34 36 200 35 minecraft:gravel
execute if score #zs room matches 3 run fill 38 200 35 41 200 37 minecraft:gravel
execute if score #zs room matches 3 run fill 52 200 25 56 200 28 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 54 200 27 56 200 29 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 24 200 31 28 200 34 minecraft:gravel
execute if score #zs room matches 3 run fill 20 210 31 20 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 201 23 20 203 24 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 206 26 20 207 26 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 20 206 34 20 207 38 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 209 26 20 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 33 210 20 36 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 38 209 20 39 210 20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 26 210 20 31 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 26 203 20 27 206 20 minecraft:granite
execute if score #zs room matches 3 run fill 37 205 20 38 205 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 35 209 39 38 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 30 206 39 31 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 29 209 39 29 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 25 206 39 28 208 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 20 59 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 206 36 59 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 59 201 28 59 201 29 minecraft:moss_block
execute if score #zs room matches 3 run fill 59 210 31 59 210 32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 59 210 31 59 210 34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 56 202 20 59 203 20 minecraft:andesite
execute if score #zs room matches 3 run fill 41 210 20 46 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 52 202 39 54 203 39 minecraft:andesite
execute if score #zs room matches 3 run fill 57 209 39 57 210 39 minecraft:andesite
execute if score #zs room matches 3 run fill 49 209 39 53 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 34 201 25 34 201 27 minecraft:podzol
execute if score #zs room matches 3 run fill 35 201 26 35 201 32 minecraft:podzol
execute if score #zs room matches 3 run fill 57 201 27 58 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 28 33 201 28 minecraft:podzol
execute if score #zs room matches 3 run fill 26 201 29 26 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 30 34 201 30 minecraft:podzol
execute if score #zs room matches 3 run fill 56 201 33 56 201 37 minecraft:podzol
execute if score #zs room matches 3 run fill 34 201 28 34 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 34 202 28 34 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 27 201 29 33 201 29 minecraft:dirt
execute if score #zs room matches 3 run fill 27 202 29 33 202 29 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 38 42 207 38 minecraft:stone
execute if score #zs room matches 3 run fill 38 208 38 42 208 38 minecraft:podzol
execute if score #zs room matches 3 run fill 47 186 26 55 199 31 minecraft:stone
execute if score #zs room matches 3 run fill 26 186 32 33 199 39 minecraft:stone
execute if score #zs room matches 4 run fill 48 186 27 54 186 30 minecraft:dirt
execute if score #zs room matches 5 run fill 48 187 27 54 188 30 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill 48 189 27 54 201 30 minecraft:air
execute if score #zs room matches 6 run fill 27 186 33 32 186 38 minecraft:dirt
execute if score #zs room matches 6 run fill 27 187 33 32 188 38 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 27 189 33 32 201 38 minecraft:air
execute if score #zs room matches 6 positioned 26 201 23 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 46 201 35 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned 52 201 36 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 31 201 23 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 6 positioned 30 203 29 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 6 positioned 37 201 25 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 29 202 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 53 201 31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 26 201 34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 29 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 47 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 43 201 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 40 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 28 201 22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 53 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 21 201 30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 30 201 33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 40 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 58 202 35 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 51 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 42 201 22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 50 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 run setblock 39 209 38 minecraft:short_grass keep
execute if score #zs room matches 7 positioned 51 201 34 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 7 positioned 45 201 32 run function rlk:room/prop/p_oak
execute if score #zs room matches 7 positioned 44 201 32 run function rlk:room/prop/p_grass
return 7
