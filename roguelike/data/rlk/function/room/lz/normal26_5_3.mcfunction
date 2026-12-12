# 구역 건설 (normal26_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 52 200 36 55 200 39 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 52 200 29 55 200 32 minecraft:moss_block
execute if score #zs room matches 4 run fill 51 200 33 54 200 34 minecraft:moss_block
execute if score #zs room matches 4 run fill 52 200 53 53 200 55 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 51 200 53 54 200 56 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 205 32 20 208 35 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 206 27 20 206 32 minecraft:granite
execute if score #zs room matches 4 run fill 20 201 39 20 202 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 203 32 20 203 36 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 28 201 20 33 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 30 209 20 33 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 201 20 36 204 20 minecraft:andesite
execute if score #zs room matches 4 run fill 26 201 20 27 202 20 minecraft:andesite
execute if score #zs room matches 4 run fill 23 209 20 24 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 34 210 39 34 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 32 205 39 33 208 39 minecraft:moss_block
execute if score #zs room matches 4 run fill 23 210 39 26 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 208 24 59 209 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 35 59 202 35 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 59 210 24 59 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 23 59 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 207 20 54 209 20 minecraft:andesite
execute if score #zs room matches 4 run fill 51 207 20 52 210 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 202 20 43 203 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 49 204 20 49 207 20 minecraft:granite
execute if score #zs room matches 4 run fill 43 201 20 45 204 20 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 201 41 40 201 41 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 208 48 40 210 50 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 209 40 40 210 45 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 208 43 40 210 45 minecraft:tuff
execute if score #zs room matches 4 run fill 59 210 40 59 210 43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 202 52 59 202 53 minecraft:andesite
execute if score #zs room matches 4 run fill 59 202 42 59 205 44 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 53 59 202 53 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 47 59 201 52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 42 59 206 45 minecraft:moss_block
execute if score #zs room matches 4 run fill 47 209 59 48 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 53 202 59 58 202 59 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 209 59 44 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 49 207 59 49 208 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 43 201 59 44 204 59 minecraft:andesite
execute if score #zs room matches 4 run fill 53 209 59 58 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 23 201 21 23 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 21 41 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 49 201 21 49 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 24 42 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 24 48 201 24 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 25 47 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 26 28 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 27 28 201 27 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 28 22 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 28 27 201 28 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 29 26 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 32 41 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 33 43 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 34 39 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 34 44 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 36 201 35 37 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 35 43 201 35 minecraft:podzol
execute if score #zs room matches 4 run fill 45 201 36 45 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 37 43 201 37 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 38 42 201 41 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 41 41 201 42 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 47 42 201 48 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 49 42 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 58 41 201 58 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 21 22 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 21 202 21 22 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 21 42 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 21 42 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 48 201 21 48 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill 48 202 21 48 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 23 43 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 23 43 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 47 201 23 47 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 47 202 23 47 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 24 44 201 24 minecraft:dirt
execute if score #zs room matches 4 run fill 44 202 24 44 202 24 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 26 23 201 26 minecraft:dirt
execute if score #zs room matches 4 run fill 23 202 26 23 202 26 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 27 25 201 27 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 27 25 202 27 minecraft:podzol
execute if score #zs room matches 4 run fill 40 201 34 41 201 39 minecraft:dirt
execute if score #zs room matches 4 run fill 40 202 34 41 202 39 minecraft:podzol
execute if score #zs room matches 4 run fill 38 201 35 39 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill 38 202 35 39 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill 42 201 35 42 201 37 minecraft:dirt
execute if score #zs room matches 4 run fill 42 202 35 42 202 37 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 36 43 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill 43 202 36 43 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 40 41 201 40 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 40 41 202 40 minecraft:podzol
execute if score #zs room matches 4 run fill 41 201 49 41 201 57 minecraft:dirt
execute if score #zs room matches 4 run fill 41 202 49 41 202 57 minecraft:podzol
execute if score #zs room matches 4 run fill 43 201 21 47 202 22 minecraft:dirt
execute if score #zs room matches 4 run fill 43 203 21 47 203 22 minecraft:podzol
execute if score #zs room matches 4 run fill 44 201 23 44 202 23 minecraft:dirt
execute if score #zs room matches 4 run fill 44 203 23 44 203 23 minecraft:podzol
execute if score #zs room matches 4 run fill 52 201 48 53 206 48 minecraft:andesite
execute if score #zs room matches 5 run fill 52 207 48 53 207 48 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 47 53 206 47 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 47 53 207 47 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 24 46 207 24 minecraft:andesite
execute if score #zs room matches 5 run fill 45 208 24 46 208 24 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 27 24 207 28 minecraft:andesite
execute if score #zs room matches 5 run fill 24 208 27 24 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 27 30 207 27 minecraft:andesite
execute if score #zs room matches 5 run fill 30 208 27 30 208 27 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 36 35 207 37 minecraft:andesite
execute if score #zs room matches 5 run fill 34 208 36 35 208 37 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 40 58 207 41 minecraft:andesite
execute if score #zs room matches 5 run fill 56 208 40 58 208 41 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 42 56 207 43 minecraft:andesite
execute if score #zs room matches 5 run fill 56 208 42 56 208 43 minecraft:podzol
execute if score #zs room matches 5 run fill 45 201 23 46 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 45 208 23 46 208 23 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 27 23 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 27 23 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 27 29 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 27 29 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 28 30 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 28 30 208 28 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 36 37 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 36 37 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 38 35 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 34 208 38 35 208 38 minecraft:podzol
execute if score #zs room matches 5 run fill 57 201 42 58 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 57 208 42 58 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 56 201 44 56 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 56 208 44 56 208 44 minecraft:podzol
execute if score #zs room matches 5 run fill 20 186 31 27 199 39 minecraft:stone
execute if score #zs room matches 6 run fill 44 186 39 49 199 48 minecraft:stone
execute if score #zs room matches 6 run fill 44 186 47 48 199 50 minecraft:stone
execute if score #zs room matches 6 run fill 44 186 52 48 199 59 minecraft:stone
execute if score #zs room matches 7 run fill 21 186 32 26 186 38 minecraft:dirt
execute if score #zs room matches 7 run fill 21 187 32 26 188 38 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 7 run fill 45 186 40 48 186 47 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 40 48 188 47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 8 run fill 45 186 48 47 186 49 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 48 47 188 49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 8 run fill 45 186 53 47 186 58 minecraft:dirt
execute if score #zs room matches 8 run fill 45 187 53 47 188 58 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 8 positioned 40 201 28 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned 32 201 26 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 49 201 43 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned 44 201 26 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 38 201 26 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 45 202 36 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 51 201 37 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned 58 201 48 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned 33 201 30 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned 53 201 23 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned 51 201 58 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 41 201 43 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 53 201 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 39 203 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 25 202 28 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 54 201 25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 33 201 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 52 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 48 201 46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 31 201 28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 32 201 30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 22 203 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 23 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 47 203 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 32 201 38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 57 201 56 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 22 203 27 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 42 202 52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 48 201 47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 34 201 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 45 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 30 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 52 201 33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 28 201 35 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 28 202 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 53 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock 23 209 27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 24 209 27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 29 209 28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 30 209 27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 34 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 35 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 35 209 37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 36 209 36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 36 209 37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 36 209 38 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 37 209 36 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 37 209 37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 45 209 23 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 45 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 46 209 23 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 46 209 24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 52 208 47 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 56 209 41 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 56 209 42 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 56 209 44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 57 209 40 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 57 209 41 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 57 209 43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 57 209 44 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 58 209 40 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 58 209 41 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 58 209 42 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 58 209 43 minecraft:short_grass keep
execute if score #zs room matches 9 positioned 36 201 27 run function rlk:room/prop/p_oak
return 9
