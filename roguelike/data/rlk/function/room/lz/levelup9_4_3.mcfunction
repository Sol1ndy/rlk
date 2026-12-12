# 구역 건설 (levelup9_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 34 200 -42 37 200 -40 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 24 200 -25 25 200 -23 minecraft:gravel
execute if score #zs room matches 4 run fill 25 200 -48 28 200 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill 3 200 -46 5 200 -43 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 33 200 -34 35 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 203 -54 0 206 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 0 205 -58 0 208 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 7 210 -60 8 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 201 -60 17 202 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 208 -60 8 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 16 210 -41 19 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 6 206 -41 11 209 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -41 0 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 209 -41 12 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 205 -41 17 205 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 39 210 -55 39 210 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 39 210 -42 39 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 39 209 -43 39 209 -42 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 205 -60 39 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 27 204 -60 27 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 23 208 -60 23 208 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 31 207 -60 35 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 28 210 -60 33 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 20 203 -35 20 206 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 201 -37 20 201 -36 minecraft:andesite
execute if score #zs room matches 4 run fill 20 204 -27 20 205 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 20 209 -37 20 210 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 207 -33 20 207 -33 minecraft:andesite
execute if score #zs room matches 4 run fill 39 203 -27 39 206 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 39 206 -37 39 207 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 39 202 -35 39 204 -32 minecraft:granite
execute if score #zs room matches 4 run fill 21 203 -21 26 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 37 210 -21 38 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 31 209 -21 36 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 24 201 -59 25 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 20 201 -58 23 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill 26 201 -58 26 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 -57 20 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -57 27 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -55 16 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 13 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -54 18 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 25 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -53 11 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -52 10 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -52 16 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -52 24 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -50 15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -50 21 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -45 19 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -33 29 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -31 28 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -31 38 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -30 38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -27 35 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -26 36 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -25 37 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -57 25 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -57 25 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -56 21 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 21 202 -56 21 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -56 25 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 24 202 -56 25 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -54 24 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 22 202 -54 24 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -31 29 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 29 202 -31 29 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -30 30 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -30 30 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -30 37 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -30 37 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -29 37 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -29 37 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -28 35 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 30 202 -28 35 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -26 37 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -26 37 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -29 30 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 30 203 -29 30 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -29 35 202 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 33 203 -29 35 203 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 20 207 -59 minecraft:andesite
execute if score #zs room matches 5 run fill 18 208 -59 20 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 22 201 -56 23 207 -55 minecraft:andesite
execute if score #zs room matches 5 run fill 22 208 -56 23 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -52 14 207 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 14 208 -52 14 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -59 23 207 -59 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 -59 23 208 -59 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -52 15 207 -51 minecraft:stone
execute if score #zs room matches 5 run fill 15 208 -52 15 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -30 32 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 -30 32 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 31 186 -40 36 199 -33 minecraft:stone
execute if score #zs room matches 6 run fill 20 186 -39 26 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 28 186 -39 32 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 35 186 -39 39 199 -35 minecraft:stone
execute if score #zs room matches 6 run fill 32 186 -39 35 186 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 32 187 -39 35 188 -34 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 32 189 -39 35 201 -34 minecraft:air
execute if score #zs room matches 7 run fill 21 186 -38 25 186 -36 minecraft:dirt
execute if score #zs room matches 7 run fill 21 187 -38 25 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 29 186 -38 31 186 -36 minecraft:dirt
execute if score #zs room matches 7 run fill 29 187 -38 31 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 29 189 -38 31 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 36 186 -38 38 186 -36 minecraft:dirt
execute if score #zs room matches 7 run fill 36 187 -38 38 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 36 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 7 positioned 11 202 -49 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned 26 201 -31 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned 32 201 -41 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned 21 201 -22 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 31 201 -56 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned 11 201 -59 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned 22 201 -47 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned 9 201 -57 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 7 positioned 31 201 -33 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned 6 201 -54 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 22 201 -43 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned 23 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 22 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 34 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 28 202 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 10 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 202 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 33 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 32 203 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 26 201 -36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 5 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 27 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 35 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 12 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 12 201 -45 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 23 201 -50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 10 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 20 202 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 28 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 18 209 -59 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 19 209 -59 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 20 209 -59 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 -59 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 22 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 22 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -59 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 23 209 -56 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 32 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 32 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 30 201 -45 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 28 201 -42 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 28 201 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 29 201 -45 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 25 201 -44 run function rlk:room/prop/p_dandelion
return 8
