# 구역 건설 (normal4_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -41 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -35 200 -14 -31 200 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill -46 200 -22 -45 200 -19 minecraft:moss_block
execute if score #zs room matches 5 run fill -53 200 -30 -49 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -59 200 -6 -57 200 -3 minecraft:gravel
execute if score #zs room matches 5 run fill -37 200 -38 -33 200 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 200 -11 -25 200 -8 minecraft:gravel
execute if score #zs room matches 5 run fill -60 205 -26 -60 205 -22 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 204 -25 -60 204 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -60 201 -39 -60 201 -36 minecraft:andesite
execute if score #zs room matches 5 run fill -51 206 -40 -48 208 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -56 201 -40 -54 201 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -51 209 -40 -48 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -11 -60 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -19 -60 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 208 -7 -60 210 -6 minecraft:andesite
execute if score #zs room matches 5 run fill -50 201 -1 -49 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 203 -1 -42 205 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -1 -49 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -48 204 -1 -46 206 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 205 -29 -21 208 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -21 204 -39 -21 206 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 201 -34 -21 201 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 210 -33 -21 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -33 -21 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -34 207 -40 -31 207 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -30 210 -40 -26 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -21 208 -8 -21 210 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -28 201 -1 -28 201 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -24 210 -1 -23 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -36 201 -34 -34 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -33 -37 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -33 -32 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -32 -39 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -32 -24 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -32 -22 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -31 -38 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -31 -34 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -31 -29 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -31 -24 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -30 -55 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -30 -40 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -30 -30 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -29 -59 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -29 -54 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -36 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -28 -53 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -28 -31 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -25 -30 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -25 -22 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -24 -32 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -23 -55 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -28 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -22 -25 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -21 -26 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -19 -30 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -18 -29 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -16 -56 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -16 -27 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -15 -28 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -14 -57 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -13 -59 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -31 -25 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -31 -25 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -30 -23 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -30 -23 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -29 -29 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 -29 -29 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -29 -27 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -29 -27 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -28 -30 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -30 202 -28 -30 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -28 -28 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -28 202 -28 -28 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -28 -22 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -24 -59 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -24 -59 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -23 -56 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -23 -56 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -23 -25 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -23 -25 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -22 -55 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -57 202 -22 -55 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -21 -55 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -56 202 -21 -55 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -21 -23 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -21 -23 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -20 -55 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -20 -55 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -20 -26 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -20 -26 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -20 -22 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 -20 -22 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -19 -54 201 -19 minecraft:dirt
execute if score #zs room matches 6 run fill -54 202 -19 -54 202 -19 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -18 -28 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -18 -28 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -17 -56 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -56 202 -17 -56 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -17 -27 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -17 -27 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -16 -57 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -16 -57 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -15 -58 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -15 -58 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -14 -59 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -14 -59 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -14 -55 201 -14 minecraft:stone
execute if score #zs room matches 6 run fill -55 202 -14 -55 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -18 -49 202 -17 minecraft:andesite
execute if score #zs room matches 6 run fill -54 203 -18 -49 203 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -16 -49 202 -13 minecraft:andesite
execute if score #zs room matches 6 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -22 -58 202 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -59 203 -22 -58 203 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -21 -57 202 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -57 203 -21 -57 203 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -20 -56 202 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -56 203 -20 -56 203 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -16 -52 202 -13 minecraft:stone
execute if score #zs room matches 6 run fill -54 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -37 -45 206 -37 minecraft:andesite
execute if score #zs room matches 6 run fill -45 207 -37 -45 207 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -30 -37 206 -30 minecraft:andesite
execute if score #zs room matches 6 run fill -37 207 -30 -37 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -14 -37 206 -13 minecraft:andesite
execute if score #zs room matches 6 run fill -37 207 -14 -37 207 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -13 -38 206 -13 minecraft:andesite
execute if score #zs room matches 6 run fill -38 207 -13 -38 207 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -37 -46 206 -36 minecraft:stone
execute if score #zs room matches 6 run fill -46 207 -37 -46 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -36 -45 206 -36 minecraft:stone
execute if score #zs room matches 6 run fill -45 207 -36 -45 207 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -35 -59 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill -59 207 -35 -59 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -31 -36 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill -37 207 -31 -36 207 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -30 -36 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill -36 207 -30 -36 207 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -13 -36 206 -13 minecraft:stone
execute if score #zs room matches 6 run fill -36 207 -13 -36 207 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -12 -37 206 -12 minecraft:stone
execute if score #zs room matches 6 run fill -37 207 -12 -37 207 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -7 -29 206 -6 minecraft:stone
execute if score #zs room matches 6 run fill -30 207 -7 -29 207 -6 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -11 -43 207 -10 minecraft:andesite
execute if score #zs room matches 6 run fill -44 208 -11 -43 208 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -10 -45 207 -9 minecraft:andesite
execute if score #zs room matches 6 run fill -45 208 -10 -45 208 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -9 -44 207 -9 minecraft:andesite
execute if score #zs room matches 6 run fill -44 208 -9 -44 208 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -31 -28 207 -29 minecraft:stone
execute if score #zs room matches 6 run fill -28 208 -31 -28 208 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -30 -29 207 -30 minecraft:stone
execute if score #zs room matches 6 run fill -29 208 -30 -29 208 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -30 -27 207 -30 minecraft:stone
execute if score #zs room matches 6 run fill -27 208 -30 -27 208 -30 minecraft:podzol
execute if score #zs room matches 6 positioned -54 201 -10 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -50 204 -18 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -55 202 -25 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -44 201 -32 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 6 positioned -30 201 -10 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned -35 201 -7 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -48 201 -34 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned -50 201 -8 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -48 201 -11 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -26 203 -18 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -24 202 -32 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -57 201 -11 run function rlk:room/prop/p_crates
execute if score #zs room matches 6 positioned -41 201 -7 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned -48 201 -29 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned -57 204 -21 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -48 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -41 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -37 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -25 201 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -37 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -47 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -27 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -58 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -45 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -23 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -32 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -38 202 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -41 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -50 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -25 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -41 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -37 201 -21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -38 201 -34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -29 203 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -31 202 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -29 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -35 202 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -42 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -29 201 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -34 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -56 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -58 204 -21 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -24 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -55 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -56 202 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -44 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -42 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 run setblock -59 208 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -59 208 -34 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 208 -32 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -59 208 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -46 208 -36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -45 208 -36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -45 209 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -45 209 -9 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -44 209 -10 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -44 209 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -43 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -43 209 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -38 208 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 208 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 208 -14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -37 208 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -36 208 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -28 209 -31 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -28 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -28 209 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -27 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -40 201 -37 run function rlk:room/prop/p_birch
execute if score #zs room matches 7 positioned -30 201 -35 run function rlk:room/prop/p_oak
execute if score #zs room matches 7 positioned -55 201 -33 run function rlk:room/prop/p_birch
return 7
