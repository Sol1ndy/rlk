# 구역 건설 (levelup9_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -25 200 14 -23 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 -6 -33 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 -7 -31 200 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 200 14 -24 200 17 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 -14 -60 210 -11 minecraft:andesite
execute if score #zs room matches 5 run fill -60 208 -12 -60 210 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -60 201 -2 -60 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 209 -20 -43 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 209 -20 -56 210 -20 minecraft:andesite
execute if score #zs room matches 5 run fill -43 202 -20 -42 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -43 210 -20 -41 210 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 4 -60 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 8 -60 210 10 minecraft:granite
execute if score #zs room matches 5 run fill -60 204 14 -60 204 17 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 10 -60 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 207 6 -60 208 8 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 209 12 -60 210 14 minecraft:andesite
execute if score #zs room matches 5 run fill -50 203 19 -48 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill -46 201 19 -43 201 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -45 201 19 -44 201 19 minecraft:andesite
execute if score #zs room matches 5 run fill -55 201 19 -53 202 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 206 -15 -21 206 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -16 -21 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -12 -21 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -19 -21 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 204 -20 -35 204 -20 minecraft:andesite
execute if score #zs room matches 5 run fill -23 210 -20 -22 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 209 -20 -30 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 206 -20 -29 208 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -25 209 -20 -25 209 -20 minecraft:granite
execute if score #zs room matches 5 run fill -21 209 0 -21 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 208 9 -21 209 10 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 206 3 -21 208 4 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 206 5 -21 207 7 minecraft:andesite
execute if score #zs room matches 5 run fill -21 205 8 -21 208 10 minecraft:moss_block
execute if score #zs room matches 5 run fill -28 210 19 -27 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -32 209 19 -28 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -31 202 19 -31 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -38 203 19 -37 204 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -19 -41 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -36 201 -19 -34 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -19 -22 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -18 -37 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -18 -32 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -17 -39 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -17 -31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -16 -38 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -16 -32 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -15 -57 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -15 -40 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -15 -30 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -14 -48 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -13 -55 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -13 -48 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -12 -38 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -12 -32 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -11 -54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -11 -33 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -10 -55 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -10 -49 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -10 -34 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -8 -50 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 0 -30 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 1 -45 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 1 -32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 2 -52 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 2 -33 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 2 -27 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 3 -53 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 3 -51 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 3 -45 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 3 -34 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 3 -26 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 4 -54 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 4 -27 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 5 -42 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 6 -41 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 6 -32 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 6 -28 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 7 -48 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -41 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 7 -29 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 8 -47 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 8 -40 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 11 -41 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 12 -43 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 13 -44 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 13 -42 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -17 -34 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -17 -34 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -16 -37 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -16 -37 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -33 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -16 -33 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -15 -38 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -15 -38 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -15 -32 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -15 -32 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -13 -49 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -13 -49 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -11 -49 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 2 -30 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 2 -30 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 3 -46 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 3 -46 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 3 -32 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 3 -32 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -28 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -28 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 4 -51 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 4 -51 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 5 -52 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 5 -52 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 6 -44 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 6 -44 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 6 -29 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 6 -29 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 7 -46 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 7 -46 202 7 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 7 -43 201 11 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 7 -43 202 11 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 8 -46 201 12 minecraft:dirt
execute if score #zs room matches 6 run fill -46 202 8 -46 202 12 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 8 -42 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 8 -42 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 18 -48 206 18 minecraft:andesite
execute if score #zs room matches 6 run fill -48 207 18 -48 207 18 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 18 -49 206 18 minecraft:stone
execute if score #zs room matches 6 run fill -50 207 18 -49 207 18 minecraft:podzol
execute if score #zs room matches 6 run fill -28 186 -20 -24 199 -8 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -6 -24 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -55 186 9 -49 199 14 minecraft:stone
execute if score #zs room matches 7 run fill -27 186 -19 -25 186 -9 minecraft:dirt
execute if score #zs room matches 7 run fill -27 187 -19 -25 188 -9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -27 189 -19 -25 201 -9 minecraft:air
execute if score #zs room matches 8 run fill -27 186 -5 -25 186 -1 minecraft:dirt
execute if score #zs room matches 8 run fill -27 187 -5 -25 188 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -5 -25 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -54 186 10 -50 186 13 minecraft:dirt
execute if score #zs room matches 8 run fill -54 187 10 -50 188 13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -54 189 10 -50 201 13 minecraft:air
execute if score #zs room matches 8 positioned -49 203 4 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned -47 201 -14 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -46 201 -3 run function rlk:room/prop/p_crates
execute if score #zs room matches 8 positioned -37 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -53 201 -3 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -36 201 13 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -39 201 10 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -57 201 -6 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -37 203 -12 run function rlk:room/prop/p_crates
execute if score #zs room matches 8 positioned -29 201 -2 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -55 201 9 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned -32 202 -17 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -56 201 14 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned -41 201 -16 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned -29 201 12 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -27 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -50 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -40 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -50 202 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -26 201 -15 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -38 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -34 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -27 202 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -39 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -29 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -28 201 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -55 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -28 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -36 203 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -35 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -54 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -44 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -33 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -51 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -28 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -58 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -29 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -35 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -44 201 -6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -31 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -59 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -48 202 2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -25 201 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -26 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock -50 208 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -49 208 18 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -48 208 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -45 201 -12 run function rlk:room/prop/p_birch
execute if score #zs room matches 9 positioned -42 201 -8 run function rlk:room/prop/p_oak
return 9
