# 구역 건설 (normal5_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 25 200 -50 28 200 -48 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 36 200 -36 37 200 -35 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 7 200 -26 8 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 -32 36 200 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill 27 200 -31 30 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill 7 200 -31 11 200 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill 13 200 -34 16 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 32 200 -57 35 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 27 200 -33 31 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 23 200 -45 25 200 -44 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 209 -36 0 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 -39 0 208 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 -26 0 210 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -26 0 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 0 206 -32 0 206 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill 9 201 -40 11 202 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 -40 2 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 2 207 -40 7 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 6 210 -40 11 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 3 204 -40 3 204 -40 minecraft:granite
execute if score #zs room matches 4 run fill 14 202 -21 19 203 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 207 -21 5 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 17 210 -21 19 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 201 -21 10 202 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 210 -46 20 210 -46 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -49 20 210 -48 minecraft:andesite
execute if score #zs room matches 4 run fill 20 208 -48 20 210 -45 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 205 -44 20 206 -44 minecraft:andesite
execute if score #zs room matches 4 run fill 20 203 -47 20 204 -44 minecraft:moss_block
execute if score #zs room matches 4 run fill 20 209 -48 20 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 209 -55 39 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 208 -59 39 209 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 39 210 -52 39 210 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 210 -53 39 210 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 39 204 -53 39 205 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 22 204 -60 22 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 30 209 -60 32 210 -60 minecraft:granite
execute if score #zs room matches 5 run fill 30 202 -60 33 202 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 33 210 -60 36 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 209 -28 39 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 205 -24 39 205 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 -38 39 207 -38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 204 -37 39 205 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 208 -40 39 209 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill 39 204 -29 39 207 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 25 201 -21 30 201 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 31 202 -21 35 205 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 25 205 -21 27 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 34 207 -21 37 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 33 210 -21 34 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 201 -21 37 202 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -54 36 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -53 32 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -53 37 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -52 31 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -52 38 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -51 30 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -51 38 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:andesite
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:stone
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:stone
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:podzol
execute if score #zs room matches 5 positioned 36 201 -36 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned 21 201 -33 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 35 201 -42 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned 24 201 -46 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 32 201 -38 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 27 201 -39 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 15 201 -31 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 33 201 -59 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 23 201 -22 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned 1 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 36 202 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 20 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 34 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 21 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 29 202 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 32 203 -48 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 14 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 19 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 34 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 1 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 20 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 15 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 7 201 -27 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 25 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 6 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 14 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 18 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 38 202 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 29 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 17 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 run setblock 23 207 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 24 207 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 26 207 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 27 207 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 30 209 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 31 209 -54 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 38 209 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -45 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 209 -44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 38 207 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 25 201 -40 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 6 positioned 27 201 -42 run function rlk:room/prop/p_birch
execute if score #zs room matches 6 positioned 9 201 -33 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned 26 201 -41 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 27 201 -42 run function rlk:room/prop/p_wildflower
return 6
