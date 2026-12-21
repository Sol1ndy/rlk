# 구역 건설 (normal15_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -44 200 -14 -41 200 -12 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -26 200 -38 -25 200 -36 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -18 -60 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 204 -3 -60 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -58 205 -20 -53 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -46 209 -20 -44 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -48 201 -20 -45 203 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -1 -48 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -56 210 -1 -54 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 204 -1 -46 205 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 208 -28 -40 210 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -40 210 -36 -40 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 205 -35 -40 208 -34 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -38 -40 201 -36 minecraft:andesite
execute if score #zs room matches 4 run fill -40 204 -39 -40 207 -39 minecraft:andesite
execute if score #zs room matches 4 run fill -40 205 -32 -40 207 -31 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 210 -28 -21 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 203 -39 -21 206 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -31 -21 203 -27 minecraft:andesite
execute if score #zs room matches 4 run fill -37 209 -40 -35 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 210 -40 -31 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -22 205 -40 -22 208 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -29 205 -40 -28 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -24 204 -40 -22 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 209 -40 -34 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 202 -20 -21 203 -17 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 -13 -21 210 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -21 204 -6 -21 207 -6 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 207 -12 -21 210 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -28 210 -1 -23 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 202 -1 -26 204 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -26 206 -1 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -24 206 -1 -21 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -30 -22 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -29 -28 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -29 -22 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -28 -29 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -26 -27 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -26 -23 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -25 -24 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -24 -25 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -19 -55 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -18 -54 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -17 -54 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -12 -56 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -12 -35 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -11 -57 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -55 201 -11 -55 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -10 -49 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -10 -35 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -39 201 -9 -38 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -8 -38 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -6 -37 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -5 -36 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -5 -32 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -4 -34 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -27 201 -29 -23 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill -27 202 -29 -23 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -26 -24 201 -26 minecraft:dirt
execute if score #zs room matches 4 run fill -26 202 -26 -24 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -25 -28 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -28 202 -25 -28 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -18 -57 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -59 202 -18 -57 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -17 -56 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -56 202 -17 -56 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -11 -50 201 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -50 202 -11 -50 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -10 -36 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -36 202 -10 -36 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -9 -37 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -37 202 -9 -37 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -23 -28 201 -23 minecraft:stone
execute if score #zs room matches 4 run fill -28 202 -23 -28 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -11 -51 201 -11 minecraft:stone
execute if score #zs room matches 4 run fill -51 202 -11 -51 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -11 -49 201 -11 minecraft:stone
execute if score #zs room matches 4 run fill -49 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -16 -49 202 -13 minecraft:andesite
execute if score #zs room matches 4 run fill -51 203 -16 -49 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -12 -52 202 -12 minecraft:andesite
execute if score #zs room matches 5 run fill -52 203 -12 -52 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -12 -48 202 -12 minecraft:andesite
execute if score #zs room matches 5 run fill -48 203 -12 -48 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -24 -29 202 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -29 203 -24 -29 203 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -25 -29 202 -25 minecraft:stone
execute if score #zs room matches 5 run fill -29 203 -25 -29 203 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -29 202 -23 minecraft:stone
execute if score #zs room matches 5 run fill -29 203 -23 -29 203 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -16 -52 202 -13 minecraft:stone
execute if score #zs room matches 5 run fill -52 203 -16 -52 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -16 -48 202 -13 minecraft:stone
execute if score #zs room matches 5 run fill -48 203 -16 -48 203 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -12 -49 202 -12 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 -12 -49 203 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -24 -31 203 -23 minecraft:andesite
execute if score #zs room matches 5 run fill -33 204 -24 -31 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -26 -30 203 -25 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -26 -30 204 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -24 -34 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -24 -34 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -24 -30 203 -23 minecraft:stone
execute if score #zs room matches 5 run fill -30 204 -24 -30 204 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -22 207 -20 minecraft:stone
execute if score #zs room matches 5 run fill -23 208 -24 -22 208 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -18 -30 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill -31 208 -18 -30 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -29 186 -40 -21 199 -32 minecraft:stone
execute if score #zs room matches 6 run fill -46 186 -7 -40 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -39 -22 186 -33 minecraft:dirt
execute if score #zs room matches 6 run fill -28 187 -39 -22 188 -33 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -28 189 -39 -22 201 -33 minecraft:air
execute if score #zs room matches 7 run fill -45 186 -6 -41 186 -2 minecraft:dirt
execute if score #zs room matches 7 run fill -45 187 -6 -41 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -45 189 -6 -41 201 -2 minecraft:air
execute if score #zs room matches 7 positioned -56 201 -7 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -41 201 -19 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 7 positioned -40 201 -5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -50 201 -7 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -37 201 -33 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned -40 201 -15 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 7 positioned -35 201 -18 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -32 201 -3 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned -33 201 -39 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned -57 203 -17 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -39 202 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -28 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -47 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -53 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -56 203 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -53 201 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -36 205 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -30 201 -14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -24 202 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -28 202 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -45 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -31 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -40 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -36 201 -28 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -24 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -39 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -52 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -50 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -34 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 run setblock -31 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -30 209 -18 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -30 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -23 209 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -23 209 -21 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -23 209 -20 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -22 209 -21 minecraft:short_grass keep
execute if score #zs room matches 8 positioned -31 201 -34 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned -33 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -36 202 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -39 201 -35 run function rlk:room/prop/p_grass
return 8
