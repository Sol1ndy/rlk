# 구역 건설 (normal13_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -15 200 -24 -12 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -9 200 -28 -8 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 -29 -42 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill -16 200 -35 -15 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -28 200 -26 -25 200 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 -28 -6 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -44 200 -33 -41 200 -32 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 200 -26 -54 200 -24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -39 200 -26 -38 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -60 204 -31 -60 206 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 -36 -60 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 207 -36 -60 207 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 206 -23 -60 207 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -59 210 -40 -59 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -49 203 -40 -48 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 204 -40 -56 207 -40 minecraft:granite
execute if score #zs room matches 4 run fill -59 208 -40 -59 208 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -47 204 -40 -46 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 207 -40 -52 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -60 207 -21 -57 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 209 -21 -48 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -48 201 -21 -44 203 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 209 -21 -44 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 201 -21 -43 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -43 201 -21 -41 201 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -25 210 -40 -23 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 208 -40 -31 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -39 204 -40 -37 204 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 205 -40 -32 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 210 -21 -28 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -31 207 -21 -29 208 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 209 -21 -32 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -27 207 -21 -26 207 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -30 202 -21 -30 203 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -25 210 -21 -21 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 -27 -1 208 -22 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -28 -1 210 -27 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -34 -1 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 204 -33 -1 206 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 209 -29 -1 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 -38 -1 207 -36 minecraft:granite
execute if score #zs room matches 4 run fill -17 202 -40 -17 202 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 209 -40 -16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 205 -40 -11 207 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -7 210 -40 -2 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -7 201 -40 -5 202 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -3 209 -40 -3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -6 210 -21 -5 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -15 208 -21 -15 210 -21 minecraft:granite
execute if score #zs room matches 5 run fill -17 208 -21 -17 209 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 202 -21 -17 203 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 209 -21 -19 209 -21 minecraft:granite
execute if score #zs room matches 5 run fill -1 209 -21 -1 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -52 201 -39 -52 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -39 -25 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -39 -18 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -38 -53 201 -38 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -37 -54 201 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -36 -55 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -35 -56 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -35 -17 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -34 -25 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -34 -21 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -33 -54 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -32 -53 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -32 -50 201 -32 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -30 -24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -29 -48 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -29 -23 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -28 -47 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -22 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -27 -46 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -26 -49 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -26 -45 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -26 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -23 -50 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -22 -52 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -39 -19 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -39 -19 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -37 -53 201 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -37 -53 202 -33 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -37 -25 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -37 -25 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -36 -54 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -35 -21 201 -35 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -35 -21 202 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -34 -22 201 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -34 -22 202 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -33 -24 201 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -33 -24 202 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -33 -22 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -30 -23 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -26 -48 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -26 -48 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -25 -47 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -25 -47 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -23 -49 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -23 -49 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -22 -50 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -22 -50 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -33 -23 202 -31 minecraft:dirt
execute if score #zs room matches 5 run fill -23 203 -33 -23 203 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 205 -34 minecraft:andesite
execute if score #zs room matches 5 run fill -37 206 -36 -37 206 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 205 -35 minecraft:andesite
execute if score #zs room matches 5 run fill -38 206 -35 -38 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -36 205 -35 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 -35 -36 206 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -29 -37 206 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -37 207 -29 -37 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -28 -38 206 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -38 207 -28 -38 207 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -25 206 -22 minecraft:andesite
execute if score #zs room matches 5 run fill -26 207 -22 -25 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -29 -36 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill -36 207 -29 -36 207 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -22 -24 206 -22 minecraft:stone
execute if score #zs room matches 5 run fill -24 207 -22 -24 207 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -31 -44 207 -31 minecraft:andesite
execute if score #zs room matches 5 run fill -45 208 -31 -44 208 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -30 -44 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -30 -44 208 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -29 -45 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -29 -45 208 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -60 186 -30 -51 199 -25 minecraft:stone
execute if score #zs room matches 6 run fill -60 186 -26 -54 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -59 186 -29 -52 186 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -59 187 -29 -52 188 -26 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 7 run fill -59 186 -25 -55 186 -22 minecraft:dirt
execute if score #zs room matches 7 run fill -59 187 -25 -55 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 7 positioned -19 202 -26 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 7 positioned -17 201 -31 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -7 201 -34 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned -42 201 -28 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -14 201 -31 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned -17 201 -36 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -51 201 -34 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned -57 201 -36 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -9 201 -28 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -24 203 -36 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned -39 201 -32 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -24 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -47 203 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -17 201 -30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -59 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -57 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -58 201 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -24 202 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -14 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -59 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -48 201 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -39 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -28 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -43 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -7 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -12 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -16 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -53 203 -36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -48 201 -39 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -56 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -48 203 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -46 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -3 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -16 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -46 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -45 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -44 209 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -44 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 207 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 208 -28 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 208 -27 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 207 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 207 -34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 208 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 207 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -26 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 208 -22 minecraft:short_grass keep
execute if score #zs room matches 8 positioned -12 201 -28 run function rlk:room/prop/p_oak
return 8
