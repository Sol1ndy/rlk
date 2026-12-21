# 구역 건설 (normal18_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -21 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -31 200 -9 -30 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill -23 200 -10 -22 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -8 200 -30 -7 200 -28 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 200 -32 -5 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -6 200 -36 -4 200 -35 minecraft:gravel
execute if score #zs room matches 4 run fill -37 200 -8 -33 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -9 200 -14 -6 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 -16 -29 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -5 200 -33 -4 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -40 210 -12 -40 210 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -8 -40 210 -4 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 -10 -40 210 -7 minecraft:granite
execute if score #zs room matches 4 run fill -40 208 -20 -40 209 -16 minecraft:andesite
execute if score #zs room matches 4 run fill -40 208 -8 -40 209 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -40 210 -19 -40 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 -20 -36 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -28 208 -20 -26 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -39 210 -20 -34 210 -20 minecraft:granite
execute if score #zs room matches 4 run fill -38 209 -1 -34 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 210 -1 -34 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -26 204 -1 -23 204 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -38 210 -1 -37 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -22 -20 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -32 -20 204 -32 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -27 -20 204 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 -31 -20 210 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -35 -20 208 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 205 -31 -1 206 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -1 207 -28 -1 210 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 210 -33 -1 210 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -1 209 -24 -1 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 207 -30 -1 207 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 209 -33 -1 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 210 -40 -6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 209 -40 -7 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -14 206 -40 -11 209 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -40 -15 203 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -13 210 -40 -12 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -10 -1 204 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 206 -10 -1 209 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -1 208 -2 -1 210 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill -5 204 -1 -2 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -8 208 -1 -8 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 207 -1 -8 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -12 205 -1 -10 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -6 206 -1 -1 209 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 209 -1 -14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -18 201 -30 -14 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -30 -9 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -29 -19 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -29 -13 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -29 -10 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -28 -18 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -14 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -28 -11 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -25 -2 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -24 -2 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -23 -19 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -22 -18 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -22 -14 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -21 -15 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -20 -13 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -20 -3 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -19 -32 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -19 -20 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -18 -4 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -17 -5 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -16 -39 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 -16 -7 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -15 -38 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -15 -16 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -15 -8 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -13 -37 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -13 -33 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -12 -34 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -28 -15 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -28 -15 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -28 -10 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -28 -10 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -27 -18 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -27 -18 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -27 -14 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -27 -14 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -27 -11 201 -26 minecraft:dirt
execute if score #zs room matches 5 run fill -11 202 -27 -11 202 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -26 -19 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -26 -19 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -26 -12 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -26 -12 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -25 -9 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -9 202 -25 -9 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -24 -3 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -8 202 -24 -3 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -4 201 -23 -3 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -4 202 -23 -3 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -20 -11 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -12 202 -20 -11 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 -20 -4 201 -19 minecraft:dirt
execute if score #zs room matches 5 run fill -5 202 -20 -4 202 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -19 -33 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -19 -33 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -19 -13 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -19 -13 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -19 -6 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -19 -6 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -17 -35 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -17 -35 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -17 -7 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -17 -7 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -16 -36 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -16 -36 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -16 -8 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -16 -8 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -15 -36 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -15 -36 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -15 -33 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -15 -33 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -14 -34 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -14 -34 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -13 -36 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -13 -36 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -25 -10 202 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -11 203 -25 -10 203 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -24 -9 202 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -9 203 -24 -9 203 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -23 -5 202 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 -23 -5 203 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -20 -10 202 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -10 203 -20 -10 203 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 -20 -6 202 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -8 203 -20 -6 203 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -32 -15 205 -31 minecraft:stone
execute if score #zs room matches 5 run fill -16 206 -32 -15 206 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -28 -13 207 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -13 208 -28 -13 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -33 207 -16 minecraft:andesite
execute if score #zs room matches 5 run fill -33 208 -16 -33 208 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 -28 -12 207 -27 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -28 -12 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -17 -33 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill -34 208 -17 -33 208 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -16 -34 207 -15 minecraft:stone
execute if score #zs room matches 5 run fill -35 208 -16 -34 208 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -40 186 -10 -28 199 -4 minecraft:stone
execute if score #zs room matches 6 run fill -26 186 -9 -20 199 -3 minecraft:stone
execute if score #zs room matches 7 run fill -29 186 -8 -25 199 -4 minecraft:stone
execute if score #zs room matches 7 run fill -40 186 -5 -34 199 -3 minecraft:stone
execute if score #zs room matches 7 run fill -32 186 -5 -28 199 -3 minecraft:stone
execute if score #zs room matches 7 run fill -39 186 -9 -29 186 -5 minecraft:dirt
execute if score #zs room matches 7 run fill -39 187 -9 -29 188 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -39 189 -9 -29 201 -5 minecraft:air
execute if score #zs room matches 8 run fill -25 186 -8 -21 186 -4 minecraft:dirt
execute if score #zs room matches 8 run fill -25 187 -8 -21 188 -4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -25 189 -8 -21 201 -4 minecraft:air
execute if score #zs room matches 8 run fill -28 186 -7 -26 186 -5 minecraft:dirt
execute if score #zs room matches 8 run fill -28 187 -7 -26 188 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -28 189 -7 -26 201 -5 minecraft:air
execute if score #zs room matches 8 run fill -39 186 -4 -35 186 -4 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 -4 -35 188 -4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -4 -35 201 -4 minecraft:air
execute if score #zs room matches 8 run fill -31 186 -4 -29 186 -4 minecraft:dirt
execute if score #zs room matches 8 run fill -31 187 -4 -29 188 -4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -31 189 -4 -29 201 -4 minecraft:air
execute if score #zs room matches 8 positioned -16 203 -27 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned -19 201 -14 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -23 201 -17 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -26 201 -13 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -11 203 -18 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -11 201 -36 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 8 positioned -17 201 -8 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -5 201 -30 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned -9 204 -20 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -15 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -37 201 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -23 201 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -18 202 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -34 201 -5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -10 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -31 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -2 202 -20 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -4 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -38 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -36 201 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -35 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -16 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -19 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -5 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -11 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -12 201 -5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -10 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -14 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -11 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -29 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -12 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock -35 209 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -35 209 -15 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -34 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -34 209 -15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -33 209 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -16 207 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -15 207 -32 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -15 207 -31 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -13 209 -27 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -12 209 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -17 202 -18 run function rlk:room/prop/p_birch
return 9
