# 구역 건설 (normal6_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -9 200 -41 -6 200 -40 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -6 200 -43 -4 200 -40 minecraft:gravel
execute if score #zs room matches 4 run fill -9 200 -40 -8 200 -39 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 4 200 -56 6 200 -53 minecraft:gravel
execute if score #zs room matches 4 run fill -20 210 -58 -20 210 -54 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -58 -20 210 -58 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -55 -20 210 -55 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -56 -20 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -6 206 -60 -2 208 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -6 209 -60 -1 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 206 -60 -9 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -3 210 -60 -1 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -25 -20 210 -23 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 -29 -20 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 -29 -1 210 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 204 -33 -1 206 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -1 202 -34 -1 205 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -1 208 -30 -1 210 -26 minecraft:andesite
execute if score #zs room matches 4 run fill -12 202 -21 -11 202 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -17 209 -21 -17 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -57 19 204 -53 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 208 -56 19 210 -54 minecraft:granite
execute if score #zs room matches 4 run fill 19 206 -46 19 206 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 210 -60 16 210 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 16 204 -60 16 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 13 201 -41 16 203 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 210 -41 5 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 207 -41 12 209 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 17 207 -41 18 208 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -9 201 -59 -9 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -59 -1 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -58 -8 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -58 -2 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -56 -6 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -56 -3 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -55 -5 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -54 -17 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -53 -16 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -52 -15 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -51 3 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -50 0 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -50 5 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -49 -1 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -49 5 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -48 -2 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -48 6 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -47 5 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -46 3 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -45 -1 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -44 0 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -43 2 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -38 -4 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -37 -9 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -37 -3 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -36 -10 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -34 -2 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -31 -14 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -31 -11 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -31 -3 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -30 -15 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -30 -4 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -29 -12 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -29 -8 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -13 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -25 -15 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -22 -2 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -59 -2 201 -59 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -59 -2 202 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -58 -3 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -58 -3 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -56 -5 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -56 -5 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 3 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -50 3 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -49 0 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -49 0 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -49 4 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -49 4 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -48 -1 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -1 202 -48 -1 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -48 5 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -48 5 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -47 3 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -47 3 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -46 2 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -46 2 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -45 0 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 0 202 -45 0 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -44 1 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -44 1 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -37 -4 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -37 -4 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -36 -8 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -36 -8 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -36 -3 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -36 -3 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -35 -9 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -35 -9 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -35 -3 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -35 -3 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -32 -8 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -32 -8 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -32 -4 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -32 -4 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -31 -5 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 -31 -5 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -3 201 -23 -2 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -3 202 -23 -2 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -23 -4 201 -23 minecraft:stone
execute if score #zs room matches 5 run fill -4 202 -23 -4 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -27 -7 202 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -9 203 -27 -7 203 -27 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -49 3 202 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -49 3 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -48 0 202 -46 minecraft:dirt
execute if score #zs room matches 5 run fill 0 203 -48 0 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -47 2 202 -47 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -47 2 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -46 1 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill 1 203 -46 1 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -36 -5 202 -32 minecraft:dirt
execute if score #zs room matches 5 run fill -7 203 -36 -5 203 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -35 -8 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 -35 -8 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -35 -4 202 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -4 203 -35 -4 203 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -6 201 -27 -2 202 -24 minecraft:stone
execute if score #zs room matches 5 run fill -6 203 -27 -2 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -26 -7 202 -24 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 -26 -7 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -57 -13 205 -57 minecraft:andesite
execute if score #zs room matches 5 run fill -14 206 -57 -13 206 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -56 -13 205 -56 minecraft:stone
execute if score #zs room matches 5 run fill -14 206 -56 -13 206 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -51 18 207 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 18 208 -51 18 208 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -30 -13 207 -29 minecraft:andesite
execute if score #zs room matches 5 run fill -14 208 -30 -13 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -50 18 207 -47 minecraft:stone
execute if score #zs room matches 5 run fill 18 208 -50 18 208 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 -39 -2 207 -35 minecraft:stone
execute if score #zs room matches 5 run fill -2 208 -39 -2 208 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -31 -12 207 -31 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -31 -12 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -30 -12 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -30 -12 208 -30 minecraft:podzol
execute if score #zs room matches 5 positioned -5 201 -47 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned -10 201 -41 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -3 203 -59 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned -17 201 -32 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -5 201 -52 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned 13 201 -52 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned 8 201 -49 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned 9 201 -52 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned -10 201 -56 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned -13 201 -36 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -15 201 -40 run function rlk:room/prop/p_boulder
execute if score #zs room matches 5 positioned 7 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -13 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -8 201 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -18 201 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -8 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -13 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -8 201 -55 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -10 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -15 201 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -10 202 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned 5 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -18 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned 5 201 -59 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 201 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -7 202 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -4 204 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -18 202 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -8 202 -56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -14 202 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -2 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -11 202 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -14 201 -41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 run setblock -14 207 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -14 209 -30 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -13 207 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -13 209 -31 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -13 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -13 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -12 209 -31 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -12 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -2 209 -38 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -2 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 18 209 -51 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 18 209 -50 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 18 209 -49 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 18 209 -47 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned 12 201 -48 run function rlk:room/prop/p_oak
return 6
