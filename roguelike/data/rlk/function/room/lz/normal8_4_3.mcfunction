# 구역 건설 (normal8_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -19 200 -58 -17 200 -55 minecraft:gravel
execute if score #zs room matches 5 run fill -31 200 -25 -30 200 -24 minecraft:gravel
execute if score #zs room matches 5 run fill -40 203 -48 -40 204 -43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 209 -57 -40 210 -52 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -48 -40 203 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -52 -40 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -51 -40 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 203 -60 -21 203 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 207 -60 -36 209 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -38 209 -60 -35 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -36 207 -60 -34 209 -60 minecraft:granite
execute if score #zs room matches 5 run fill -39 202 -60 -35 202 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -40 202 -34 -40 203 -32 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 203 -33 -40 206 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 201 -38 -40 203 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -21 -24 201 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 210 -21 -31 210 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 210 -21 -36 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 206 -58 -1 207 -56 minecraft:granite
execute if score #zs room matches 5 run fill -1 202 -58 -1 204 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 -48 -1 210 -43 minecraft:granite
execute if score #zs room matches 5 run fill -1 207 -42 -1 208 -42 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 203 -58 -1 203 -58 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -60 -1 209 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -14 202 -60 -9 204 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -18 210 -60 -17 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -14 201 -60 -12 203 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 210 -29 -1 210 -28 minecraft:andesite
execute if score #zs room matches 5 run fill -1 206 -35 -1 209 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 210 -21 -1 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 207 -21 -10 207 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -13 210 -21 -9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -9 209 -21 -5 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -18 201 -52 -16 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -51 -15 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -50 -19 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -50 -14 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -49 -29 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -49 -20 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -48 -32 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -48 -21 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -48 -13 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -47 -25 201 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -47 -11 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -46 -16 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -46 -14 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -45 -17 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -45 -11 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -44 -25 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -44 -15 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -44 -10 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -43 -9 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -42 -27 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -42 -7 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -41 -28 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -41 -26 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -41 -8 201 -41 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -40 -10 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -39 -31 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -38 -32 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -38 -28 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -38 -11 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -37 -35 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -37 -27 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -36 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -34 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -36 -26 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -36 -13 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -35 -12 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -34 -13 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -34 -10 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -33 -25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -33 -10 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -30 -34 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -29 -33 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -29 -9 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -28 -11 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -27 -12 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -27 -32 201 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -32 202 -27 -32 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -50 -17 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -50 -17 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -49 -16 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -49 -16 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -48 -29 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -48 -29 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -48 -20 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -48 -20 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -47 -31 201 -42 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 -47 -31 202 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -47 -27 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -47 -27 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -47 -21 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -47 -21 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -46 -25 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -46 -25 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -45 -12 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -45 -12 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -44 -26 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -44 -26 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -44 -11 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -14 202 -44 -11 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -43 -28 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -43 -28 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -43 -10 201 -41 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -43 -10 202 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -29 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -42 -29 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -42 -26 201 -42 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -42 -26 202 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -36 -29 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -36 -29 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -35 -34 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -35 -34 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -35 -28 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -35 -28 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -33 -11 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -33 -11 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -30 -32 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -30 -32 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -29 -32 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -29 -32 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -30 -31 202 -27 minecraft:andesite
execute if score #zs room matches 6 run fill -31 203 -30 -31 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -28 -25 202 -27 minecraft:andesite
execute if score #zs room matches 6 run fill -27 203 -28 -25 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -47 -29 202 -43 minecraft:dirt
execute if score #zs room matches 6 run fill -30 203 -47 -29 203 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -46 -28 202 -44 minecraft:dirt
execute if score #zs room matches 6 run fill -28 203 -46 -28 203 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -30 -25 202 -29 minecraft:stone
execute if score #zs room matches 6 run fill -30 203 -30 -25 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -28 -28 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill -30 203 -28 -28 203 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -30 -38 207 -27 minecraft:andesite
execute if score #zs room matches 6 run fill -39 208 -30 -38 208 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -48 -15 207 -46 minecraft:stone
execute if score #zs room matches 6 run fill -15 208 -48 -15 208 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -47 -16 207 -47 minecraft:stone
execute if score #zs room matches 6 run fill -16 208 -47 -16 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -47 -14 207 -47 minecraft:stone
execute if score #zs room matches 6 run fill -14 208 -47 -14 208 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -32 -38 207 -31 minecraft:stone
execute if score #zs room matches 6 run fill -39 208 -32 -38 208 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -58 -35 199 -52 minecraft:stone
execute if score #zs room matches 6 run fill -33 186 -58 -20 199 -52 minecraft:stone
execute if score #zs room matches 7 run fill -27 186 -53 -22 199 -50 minecraft:stone
execute if score #zs room matches 8 run fill -8 186 -39 -3 199 -31 minecraft:stone
execute if score #zs room matches 9 run fill -39 186 -57 -36 186 -53 minecraft:dirt
execute if score #zs room matches 9 run fill -39 187 -57 -36 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -39 189 -57 -36 201 -53 minecraft:air
execute if score #zs room matches 9 run fill -32 186 -57 -21 186 -53 minecraft:dirt
execute if score #zs room matches 9 run fill -32 187 -57 -21 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -32 189 -57 -21 201 -53 minecraft:air
execute if score #zs room matches 10 run fill -26 186 -52 -23 186 -51 minecraft:dirt
execute if score #zs room matches 10 run fill -26 187 -52 -23 188 -51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -26 189 -52 -23 201 -51 minecraft:air
execute if score #zs room matches 10 run fill -7 186 -38 -4 186 -32 minecraft:dirt
execute if score #zs room matches 10 run fill -7 187 -38 -4 188 -32 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -7 189 -38 -4 201 -32 minecraft:air
execute if score #zs room matches 10 positioned -21 201 -30 run function rlk:room/prop/p_lantern
execute if score #zs room matches 10 positioned -24 203 -47 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -28 204 -30 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned -33 203 -32 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -37 201 -47 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 10 positioned -36 201 -50 run function rlk:room/prop/p_boulder
execute if score #zs room matches 10 positioned -36 202 -33 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 10 positioned -37 201 -41 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -20 202 -45 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -10 201 -55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -14 201 -52 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 10 positioned -7 201 -28 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -32 201 -52 run function rlk:room/prop/p_hay
execute if score #zs room matches 10 positioned -10 201 -59 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 10 positioned -12 203 -45 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 10 positioned -36 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -2 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -10 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -4 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -6 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -20 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -13 201 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -32 202 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -33 202 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -12 202 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -10 202 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -10 202 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -37 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -6 201 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -37 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -9 201 -54 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -22 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -37 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -8 201 -40 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -16 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -26 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -29 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -35 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 positioned -27 204 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -20 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 10 positioned -12 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 10 positioned -5 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 10 run setblock -39 209 -32 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -30 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -29 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -39 209 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -39 209 -27 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -32 minecraft:short_grass keep
execute if score #zs room matches 10 run setblock -38 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -16 209 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -15 209 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -15 209 -46 minecraft:short_grass keep
execute if score #zs room matches 11 positioned -17 201 -35 run function rlk:room/prop/p_birch
execute if score #zs room matches 11 positioned -19 201 -32 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 11 positioned -18 201 -28 run function rlk:room/prop/p_birch
execute if score #zs room matches 11 positioned -17 201 -35 run function rlk:room/prop/p_litter
return 11
