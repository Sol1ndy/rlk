# 구역 건설 (normal19_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -31 200 -45 -30 200 -44 minecraft:gravel
execute if score #zs room matches 5 run fill -48 200 -8 -45 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -52 200 -10 -51 200 -8 minecraft:gravel
execute if score #zs room matches 5 run fill -38 200 -38 -37 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -25 -60 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 206 -29 -60 209 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 206 -31 -60 206 -28 minecraft:andesite
execute if score #zs room matches 5 run fill -60 204 -34 -60 205 -29 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 -33 -60 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 205 -40 -50 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -50 209 -40 -48 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -57 210 -40 -54 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -48 201 -40 -43 201 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 203 -20 -60 206 -17 minecraft:andesite
execute if score #zs room matches 5 run fill -60 209 -7 -60 210 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -60 205 -11 -60 206 -11 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 206 -5 -60 209 -4 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 201 -8 -41 201 -4 minecraft:granite
execute if score #zs room matches 5 run fill -41 206 -13 -41 209 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -41 206 -11 -41 209 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -41 207 -17 -41 210 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -41 209 -11 -41 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 209 -1 -49 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -46 204 -1 -45 207 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -57 210 -1 -52 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 201 -1 -58 204 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -55 209 -1 -52 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 204 -1 -54 205 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -40 206 -46 -40 208 -46 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 206 -52 -40 208 -52 minecraft:granite
execute if score #zs room matches 5 run fill -40 201 -55 -40 201 -53 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 -43 -40 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 204 -60 -21 204 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -21 210 -53 -21 210 -49 minecraft:andesite
execute if score #zs room matches 5 run fill -21 201 -48 -21 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -21 210 -58 -21 210 -57 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 206 -46 -21 208 -42 minecraft:granite
execute if score #zs room matches 5 run fill -21 204 -54 -21 205 -49 minecraft:andesite
execute if score #zs room matches 5 run fill -34 210 -60 -33 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -30 210 -60 -27 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -34 208 -60 -30 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -29 205 -60 -25 208 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -37 205 -60 -37 208 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 202 -24 -21 205 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 203 -40 -21 204 -36 minecraft:andesite
execute if score #zs room matches 5 run fill -21 210 -27 -21 210 -24 minecraft:andesite
execute if score #zs room matches 5 run fill -21 204 -27 -21 206 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 204 -34 -21 205 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -35 204 -21 -35 207 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -36 203 -21 -35 204 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 208 -21 -35 208 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -57 -36 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -54 -38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -43 -28 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -42 -31 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -42 -27 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -41 -33 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -26 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -38 -33 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -35 -44 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -34 -45 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -34 -42 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 -33 -41 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 -32 -41 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -27 -44 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -27 -39 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -27 -24 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -26 -40 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 -25 -41 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 -20 -42 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -19 -45 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -18 -47 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -17 -48 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -28 -26 201 -28 minecraft:andesite
execute if score #zs room matches 5 run fill -26 202 -28 -26 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -42 -30 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -42 -30 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -41 -31 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -41 -31 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -39 -33 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -39 -33 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -39 -27 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -39 -27 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -37 -28 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -37 -28 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -33 -43 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -33 -43 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -32 -42 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -32 -42 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -28 -25 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -28 -25 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -27 -43 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -27 -43 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -27 -41 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -27 -41 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -28 -24 201 -28 minecraft:stone
execute if score #zs room matches 6 run fill -24 202 -28 -24 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -33 -22 202 -33 minecraft:andesite
execute if score #zs room matches 6 run fill -27 203 -33 -22 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -32 -22 202 -29 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 -32 -22 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -46 205 -2 minecraft:andesite
execute if score #zs room matches 6 run fill -48 206 -2 -46 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -58 206 -23 minecraft:stone
execute if score #zs room matches 6 run fill -59 207 -28 -58 207 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -57 -38 207 -57 minecraft:andesite
execute if score #zs room matches 6 run fill -39 208 -57 -38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -56 -38 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill -39 208 -56 -38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -37 -29 207 -36 minecraft:stone
execute if score #zs room matches 6 run fill -30 208 -37 -29 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -51 -30 199 -46 minecraft:stone
execute if score #zs room matches 7 run fill -54 186 -21 -50 199 -11 minecraft:stone
execute if score #zs room matches 7 run fill -39 186 -50 -31 186 -47 minecraft:dirt
execute if score #zs room matches 7 run fill -39 187 -50 -31 188 -47 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 8 run fill -53 186 -20 -51 186 -12 minecraft:dirt
execute if score #zs room matches 8 run fill -53 187 -20 -51 188 -12 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 8 positioned -38 201 -37 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -35 201 -28 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned -44 202 -26 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -55 201 -7 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned -50 201 -23 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned -31 201 -33 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned -27 201 -45 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -43 202 -12 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -25 201 -38 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -24 201 -24 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 8 positioned -30 201 -48 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -48 201 -6 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 8 positioned -25 204 -31 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned -59 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -37 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -43 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -54 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -33 202 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -41 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -41 202 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -49 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -55 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -53 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -24 204 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -56 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -34 201 -47 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -49 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -24 201 -52 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -28 203 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -48 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -42 202 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -35 201 -51 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -24 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -39 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -30 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -35 201 -58 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -36 202 -56 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -46 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -26 201 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -59 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock -59 208 -28 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 208 -26 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -59 208 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -59 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 208 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -58 208 -25 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -58 208 -24 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -58 208 -23 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -48 207 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -39 209 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -39 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -39 209 -55 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -38 209 -57 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -38 209 -56 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -38 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -29 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -57 201 -4 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -57 201 -16 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -56 201 -9 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 9 positioned -38 201 -30 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -47 201 -25 run function rlk:room/prop/p_oak
return 9
