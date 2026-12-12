# 구역 건설 (levelup8_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -19 200 -24 -16 200 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 200 -34 9 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -3 200 -34 -2 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 -27 8 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -46 13 200 -44 minecraft:gravel
execute if score #zs room matches 4 run fill -20 205 -39 -20 205 -37 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 -26 -20 210 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 201 -38 -20 202 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -20 203 -32 -20 205 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -19 207 -40 -16 208 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -7 202 -40 -3 205 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -18 209 -40 -14 209 -40 minecraft:granite
execute if score #zs room matches 4 run fill -6 201 -21 -3 203 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -8 205 -21 -3 206 -21 minecraft:granite
execute if score #zs room matches 4 run fill -16 209 -21 -13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 201 -21 -3 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -18 206 -21 -15 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -44 0 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -50 0 210 -49 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -58 0 210 -53 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -49 0 201 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 -45 0 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -60 19 210 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 19 209 -51 19 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -59 19 210 -58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 209 -60 10 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 201 -60 6 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 210 -60 15 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 2 210 -60 5 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 208 -36 19 210 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 204 -26 19 207 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 205 -39 19 207 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 -38 19 209 -34 minecraft:granite
execute if score #zs room matches 4 run fill 19 210 -24 19 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 209 -21 14 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 10 204 -21 14 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 4 209 -21 6 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 209 -21 10 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 17 201 -56 17 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -50 12 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -49 14 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -48 6 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -48 11 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -48 15 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -47 5 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -47 10 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -46 4 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -42 3 201 -41 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -42 5 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -41 1 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -40 2 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -40 15 201 -40 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -39 0 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -39 14 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -38 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -35 2 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -35 10 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -34 5 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -33 -7 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -33 4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -32 -14 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -32 -6 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -31 -13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -31 -7 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -31 -5 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -31 4 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -29 0 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -28 1 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -27 0 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -27 2 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -26 3 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -25 -13 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -25 13 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -24 -8 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -24 8 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -24 16 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -23 16 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -22 -8 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -56 16 201 -56 minecraft:andesite
execute if score #zs room matches 4 run fill 16 202 -56 16 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -55 16 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -55 16 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -49 11 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -49 11 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -48 10 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -48 10 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -47 9 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -47 9 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -46 7 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -46 7 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -46 9 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 -46 9 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -45 6 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -45 6 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -42 7 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -42 7 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -41 5 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -41 5 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -41 8 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -41 8 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -40 4 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -40 4 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -40 10 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -40 10 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -39 11 201 -39 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -39 11 202 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -38 2 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -38 2 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -31 -8 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -31 -8 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -30 -13 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -30 -13 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -30 -7 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -30 -7 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -27 -1 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -27 -1 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -26 -6 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -6 202 -26 -6 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -26 0 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -26 0 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -25 1 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -25 1 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -24 13 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 9 202 -24 13 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -23 14 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -23 14 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -54 16 201 -54 minecraft:stone
execute if score #zs room matches 5 run fill 16 202 -54 16 202 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -56 15 202 -56 minecraft:andesite
execute if score #zs room matches 5 run fill 15 203 -56 15 203 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -55 15 202 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 -55 15 203 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -46 8 202 -42 minecraft:dirt
execute if score #zs room matches 5 run fill 8 203 -46 8 203 -42 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -45 7 202 -43 minecraft:dirt
execute if score #zs room matches 5 run fill 7 203 -45 7 203 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -54 15 202 -54 minecraft:stone
execute if score #zs room matches 5 run fill 15 203 -54 15 203 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -57 14 203 -57 minecraft:andesite
execute if score #zs room matches 5 run fill 12 204 -57 14 204 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -56 11 203 -53 minecraft:andesite
execute if score #zs room matches 5 run fill 9 204 -56 11 204 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -54 14 203 -52 minecraft:andesite
execute if score #zs room matches 5 run fill 12 204 -54 14 204 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -57 11 203 -57 minecraft:stone
execute if score #zs room matches 5 run fill 9 204 -57 11 204 -57 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -56 14 203 -55 minecraft:stone
execute if score #zs room matches 5 run fill 12 204 -56 14 204 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -52 11 203 -52 minecraft:stone
execute if score #zs room matches 5 run fill 9 204 -52 11 204 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -39 -2 205 -39 minecraft:stone
execute if score #zs room matches 5 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -23 7 206 -22 minecraft:stone
execute if score #zs room matches 5 run fill 3 207 -23 7 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -54 1 207 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 1 208 -54 1 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -48 7 207 -48 minecraft:andesite
execute if score #zs room matches 5 run fill 7 208 -48 7 208 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -55 1 207 -55 minecraft:stone
execute if score #zs room matches 5 run fill 1 208 -55 1 208 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 7 207 -49 minecraft:stone
execute if score #zs room matches 5 run fill 7 208 -50 7 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -49 6 207 -49 minecraft:stone
execute if score #zs room matches 5 run fill 6 208 -49 6 208 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -49 8 207 -49 minecraft:stone
execute if score #zs room matches 5 run fill 8 208 -49 8 208 -49 minecraft:podzol
execute if score #zs room matches 5 positioned 1 201 -59 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 3 203 -37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 2 201 -29 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -5 202 -29 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned 7 201 -57 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -10 203 -27 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -5 201 -35 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned 15 201 -46 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned 5 203 -45 run function rlk:room/prop/p_crates
execute if score #zs room matches 5 positioned -8 203 -25 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned 11 201 -46 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned 14 201 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 15 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 8 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 202 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -3 203 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 4 202 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 5 203 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -3 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 15 201 -30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 0 202 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 14 202 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 7 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -19 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -19 201 -34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -9 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 9 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 0 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 1 203 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned 3 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -4 207 -39 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -3 207 -39 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -2 207 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -53 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 1 209 -51 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 208 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 208 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 4 208 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 4 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 5 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 6 209 -49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 6 208 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock 6 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 209 -50 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 209 -49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 7 209 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -2 203 -25 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned -11 203 -29 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned -14 202 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -15 201 -28 run function rlk:room/prop/p_dandelion
return 6
