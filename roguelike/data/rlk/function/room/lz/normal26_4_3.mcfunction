# 구역 건설 (normal26_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 48 200 3 50 200 6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 3 200 11 5 200 14 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 25 200 11 29 200 12 minecraft:gravel
execute if score #zs room matches 4 run fill 6 200 15 9 200 16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 6 7 200 7 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 0 205 1 0 208 2 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 16 0 210 17 minecraft:granite
execute if score #zs room matches 4 run fill 0 202 15 0 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 201 0 6 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 17 204 0 18 207 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 12 203 0 17 205 0 minecraft:granite
execute if score #zs room matches 4 run fill 13 209 19 14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 201 19 15 202 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 206 19 1 208 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 201 0 31 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 201 0 31 201 0 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 33 207 0 36 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill 30 210 19 33 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 24 205 19 26 205 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 28 201 19 31 202 19 minecraft:andesite
execute if score #zs room matches 4 run fill 22 201 19 25 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill 59 203 1 59 203 5 minecraft:andesite
execute if score #zs room matches 4 run fill 59 205 15 59 206 15 minecraft:andesite
execute if score #zs room matches 4 run fill 59 210 0 59 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 59 210 10 59 210 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 49 210 0 54 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill 45 207 0 50 208 0 minecraft:andesite
execute if score #zs room matches 4 run fill 55 201 0 55 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill 54 201 0 59 204 0 minecraft:tuff
execute if score #zs room matches 4 run fill 45 205 0 49 207 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 40 207 19 44 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 41 202 19 46 202 19 minecraft:granite
execute if score #zs room matches 4 run fill 57 204 19 59 206 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 48 204 19 49 204 19 minecraft:granite
execute if score #zs room matches 4 run fill 53 209 19 57 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 23 201 1 24 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 1 35 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 34 201 2 35 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 5 19 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 5 33 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 6 15 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 6 21 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 6 25 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 7 12 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 7 19 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 22 201 7 22 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 8 25 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 9 11 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 9 21 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 23 201 9 23 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 12 19 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 24 201 12 24 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill 21 201 13 21 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 14 20 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 17 57 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 51 201 18 51 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 57 201 18 57 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 30 201 1 32 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 30 202 1 32 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 33 201 2 33 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 33 202 2 33 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 25 201 4 29 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 25 202 4 29 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 18 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 7 18 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 8 15 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 8 15 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 8 19 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 8 19 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 9 20 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 9 20 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 10 14 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 10 14 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 10 21 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 10 21 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill 52 201 18 56 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 52 202 18 56 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 1 29 207 1 minecraft:andesite
execute if score #zs room matches 5 run fill 27 208 1 29 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 2 26 207 3 minecraft:andesite
execute if score #zs room matches 5 run fill 25 208 2 26 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 8 14 207 9 minecraft:andesite
execute if score #zs room matches 5 run fill 13 208 8 14 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 9 12 207 10 minecraft:andesite
execute if score #zs room matches 5 run fill 12 208 9 12 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 10 13 207 10 minecraft:andesite
execute if score #zs room matches 5 run fill 13 208 10 13 208 10 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 1 26 207 1 minecraft:stone
execute if score #zs room matches 5 run fill 25 208 1 26 208 1 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 2 29 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 2 29 208 3 minecraft:podzol
execute if score #zs room matches 5 run fill 39 186 2 46 199 8 minecraft:stone
execute if score #zs room matches 5 run fill 48 186 2 59 199 8 minecraft:stone
execute if score #zs room matches 6 run fill 3 186 8 8 199 19 minecraft:stone
execute if score #zs room matches 7 run fill 39 186 10 50 199 15 minecraft:stone
execute if score #zs room matches 8 run fill 40 186 3 45 186 7 minecraft:dirt
execute if score #zs room matches 8 run fill 40 187 3 45 188 7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 40 189 3 45 201 7 minecraft:air
execute if score #zs room matches 9 run fill 49 186 3 58 186 7 minecraft:dirt
execute if score #zs room matches 9 run fill 49 187 3 58 188 7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 49 189 3 58 201 7 minecraft:air
execute if score #zs room matches 9 run fill 4 186 9 7 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 4 187 9 7 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 4 189 9 7 201 18 minecraft:air
execute if score #zs room matches 10 run fill 40 186 11 49 186 14 minecraft:dirt
execute if score #zs room matches 10 run fill 40 187 11 49 188 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 40 189 11 49 201 14 minecraft:air
execute if score #zs room matches 10 positioned 10 201 14 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 19 201 4 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 7 201 8 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned 19 202 16 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned 37 201 9 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned 54 201 15 run function rlk:room/prop/p_crates
execute if score #zs room matches 10 positioned 48 201 3 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned 55 201 10 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned 42 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 57 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 49 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 5 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 35 202 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 13 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 24 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 6 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 49 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 19 202 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 10 201 10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned 39 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 39 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 23 202 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 13 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 40 201 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 23 202 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 47 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned 44 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 24 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned 19 202 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 run setblock 12 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 13 209 8 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 13 209 10 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 14 209 9 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 25 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 26 209 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 26 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 26 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 28 209 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 28 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 28 209 3 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 1 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock 29 209 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned 15 201 14 run function rlk:room/prop/p_oak
execute if score #zs room matches 11 positioned 16 201 16 run function rlk:room/prop/p_oak
return 11
