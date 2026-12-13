# 구역 건설 (normal7_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -20 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -20 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 3 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 4 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -5 200 14 -2 200 17 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 -29 -4 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -11 200 14 -7 200 15 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -9 200 -39 -7 200 -37 minecraft:gravel
execute if score #zs room matches 4 run fill -20 207 -26 -20 209 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 -36 -20 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 204 -30 -20 206 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -1 207 -29 -1 207 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -1 204 -37 -1 205 -37 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 206 -32 -1 209 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -27 -1 210 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill -9 210 -40 -7 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 206 -40 -17 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 201 -40 -20 204 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -6 207 -40 -3 209 -40 minecraft:granite
execute if score #zs room matches 4 run fill -15 210 -40 -15 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 207 -40 -15 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 202 -6 -20 204 -6 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -9 -20 204 -4 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 -16 -20 208 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 207 -7 -1 207 -4 minecraft:andesite
execute if score #zs room matches 4 run fill -1 203 -8 -1 206 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 206 -7 -1 208 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -10 -1 210 -8 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -20 -1 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -7 -1 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 205 15 -20 206 18 minecraft:andesite
execute if score #zs room matches 4 run fill -20 206 9 -20 206 10 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 0 -20 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 208 1 -1 208 4 minecraft:andesite
execute if score #zs room matches 4 run fill -1 206 12 -1 208 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 9 -1 210 12 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 206 19 -3 208 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -2 210 19 -2 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -3 209 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 201 19 -10 203 19 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 19 -15 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -3 201 -36 -3 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -35 -2 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -32 -4 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -31 -6 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -30 -2 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -22 -3 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -21 -11 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -21 -3 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -20 -5 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -19 -19 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -19 -10 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -19 -6 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -19 -4 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -12 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -9 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -17 -12 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -16 -12 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -13 -17 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -12 -16 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -9 -15 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -8 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -5 -6 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -4 -6 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -3 -16 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -2 -14 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -1 -12 201 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 0 -13 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 0 -5 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 1 -6 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 4 -12 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 4 -7 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -8 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 6 -9 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -34 -2 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 -34 -2 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -32 -3 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -32 -3 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -31 -4 201 -31 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -31 -4 202 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -21 -5 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -21 -5 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -20 -6 201 -20 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 -20 -6 202 -20 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -19 -7 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -17 -14 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -17 -14 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -19 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -16 -19 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -16 -13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -16 -13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -16 201 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -14 -16 202 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -4 -8 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -4 -8 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -1 -9 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -1 -9 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 0 -12 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 0 -12 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 0 -8 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 0 -8 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 1 -7 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 1 -7 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 3 -10 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 3 -10 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -9 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 5 -9 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -8 -2 205 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -3 206 -8 -2 206 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -9 -2 205 -9 minecraft:stone
execute if score #zs room matches 4 run fill -3 206 -9 -2 206 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -5 -16 206 -5 minecraft:andesite
execute if score #zs room matches 4 run fill -17 207 -5 -16 207 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -18 -7 206 -17 minecraft:stone
execute if score #zs room matches 4 run fill -8 207 -18 -7 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -17 -9 206 -16 minecraft:stone
execute if score #zs room matches 4 run fill -9 207 -17 -9 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -16 -8 206 -16 minecraft:stone
execute if score #zs room matches 4 run fill -8 207 -16 -8 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -4 -16 206 -4 minecraft:stone
execute if score #zs room matches 4 run fill -17 207 -4 -16 207 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -17 186 -40 -13 199 -34 minecraft:stone
execute if score #zs room matches 4 run fill -17 186 -32 -13 199 -20 minecraft:stone
execute if score #zs room matches 4 run fill -20 186 -28 -16 199 -24 minecraft:stone
execute if score #zs room matches 4 run fill -14 186 -28 -10 199 -24 minecraft:stone
execute if score #zs room matches 4 run fill -8 186 -28 -1 199 -24 minecraft:stone
execute if score #zs room matches 5 run fill -16 186 -39 -14 186 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -16 187 -39 -14 188 -35 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -16 189 -39 -14 201 -35 minecraft:air
execute if score #zs room matches 7 run fill -16 186 -31 -14 186 -21 minecraft:dirt
execute if score #zs room matches 7 run fill -16 187 -31 -14 188 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -16 189 -31 -14 201 -21 minecraft:air
execute if score #zs room matches 8 run fill -19 186 -27 -17 186 -25 minecraft:dirt
execute if score #zs room matches 8 run fill -19 187 -27 -17 188 -25 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -19 189 -27 -17 201 -25 minecraft:air
execute if score #zs room matches 8 run fill -13 186 -27 -11 186 -25 minecraft:dirt
execute if score #zs room matches 8 run fill -13 187 -27 -11 188 -25 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -13 189 -27 -11 201 -25 minecraft:air
execute if score #zs room matches 8 run fill -7 186 -27 -2 186 -25 minecraft:dirt
execute if score #zs room matches 8 run fill -7 187 -27 -2 188 -25 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -7 189 -27 -2 201 -25 minecraft:air
execute if score #zs room matches 8 positioned -9 201 13 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -19 201 -20 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -2 201 -19 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -16 201 -34 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -2 201 -28 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -17 203 -15 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -15 202 -2 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -13 201 -37 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned -8 201 -33 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 8 positioned -7 202 -1 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -3 201 -10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -12 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -4 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -15 201 2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -11 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -4 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -9 203 -1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -5 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -13 201 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -14 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -16 201 -1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -9 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -2 201 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -19 201 18 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -7 202 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -7 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -14 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -15 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -15 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -19 203 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -19 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -2 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -14 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -8 203 -20 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -19 202 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock -17 208 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -17 208 -4 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -16 208 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -16 208 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 208 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 208 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 208 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 208 -16 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -7 208 -18 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -7 208 -17 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -3 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -3 207 -7 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -3 207 -5 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -2 207 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -2 207 -6 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -2 207 -5 minecraft:short_grass keep
return 9
