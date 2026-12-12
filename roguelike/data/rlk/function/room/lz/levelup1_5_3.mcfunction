# 구역 건설 (levelup1_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -6 200 -38 -4 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -35 200 -5 -33 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill -38 200 -36 -37 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -20 200 -38 -18 200 -36 minecraft:gravel
execute if score #zs room matches 4 run fill -37 200 -27 -34 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill -34 200 -11 -31 200 -10 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 200 -25 -13 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -36 200 -30 -35 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -29 200 -12 -28 200 -11 minecraft:gravel
execute if score #zs room matches 4 run fill -40 201 -32 -40 201 -29 minecraft:andesite
execute if score #zs room matches 4 run fill -40 206 -40 -40 206 -35 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 207 -34 -40 207 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -40 208 -34 -40 210 -30 minecraft:granite
execute if score #zs room matches 4 run fill -40 209 -33 -40 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 207 -36 -40 209 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 209 -40 -39 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -35 210 -40 -32 210 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 201 -40 -34 201 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -10 -40 201 -6 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 -7 -40 204 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 203 -4 -40 204 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -40 204 -10 -40 206 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 206 -5 -21 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -21 210 -8 -21 210 -7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -11 -21 210 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -26 202 -1 -22 203 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -37 202 -1 -33 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 210 -1 -26 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 208 -1 -24 209 -1 minecraft:granite
execute if score #zs room matches 4 run fill -32 201 -1 -29 201 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 209 -1 -31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 -22 -1 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 -35 -1 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 -26 -1 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 210 -40 -1 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 206 -40 -6 206 -40 minecraft:granite
execute if score #zs room matches 4 run fill -13 205 -21 -8 206 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 201 -21 -5 201 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -13 207 -21 -9 207 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -39 -36 201 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -39 -22 201 -38 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -38 -21 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -37 -26 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -37 -22 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -36 -35 201 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -36 -29 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -34 -14 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -33 -22 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -33 -17 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -33 -10 201 -33 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -32 -18 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -32 -9 201 -32 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -31 -19 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -31 -15 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -31 -9 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -14 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -28 -10 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -27 -11 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -26 -22 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -26 -16 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -25 -25 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -25 -20 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -24 -27 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -24 -22 201 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -23 -26 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -23 -20 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -21 -29 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -19 -27 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -17 -26 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -16 -24 201 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -16 -22 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -15 -23 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -14 -24 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -13 -34 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -11 -22 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -10 -25 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -9 -26 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -8 -27 201 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -3 -26 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -2 -25 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -39 -29 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -39 -29 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -36 -30 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -36 -30 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -32 -11 201 -28 minecraft:dirt
execute if score #zs room matches 5 run fill -13 202 -32 -11 202 -28 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -31 -14 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 -31 -10 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 -31 -10 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -24 -23 202 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -23 -24 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -23 -24 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -23 -21 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -23 -21 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -22 -26 201 -18 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -22 -26 202 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -22 -20 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -22 -20 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 -20 -27 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill -27 202 -20 -27 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -20 -22 201 -17 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -20 -22 202 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -10 -22 201 -10 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -10 -22 202 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -9 -23 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -9 -23 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -26 201 -6 -26 201 -4 minecraft:dirt
execute if score #zs room matches 5 run fill -26 202 -6 -26 202 -4 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -5 -25 201 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -25 202 -5 -25 202 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -3 -23 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -24 202 -3 -23 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -2 -22 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -2 -22 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -32 202 -15 minecraft:andesite
execute if score #zs room matches 5 run fill -33 203 -16 -32 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -9 -22 202 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 -9 -22 203 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -8 -23 202 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -24 203 -8 -23 203 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -6 -25 202 -6 minecraft:dirt
execute if score #zs room matches 5 run fill -25 203 -6 -25 203 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -3 -22 202 -3 minecraft:dirt
execute if score #zs room matches 5 run fill -22 203 -3 -22 203 -3 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -18 -32 202 -17 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 -18 -32 203 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -16 -34 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 -16 -34 203 -15 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -6 -31 206 -6 minecraft:andesite
execute if score #zs room matches 5 run fill -32 207 -6 -31 207 -6 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -8 -30 206 -7 minecraft:stone
execute if score #zs room matches 5 run fill -31 207 -8 -30 207 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -7 -32 206 -7 minecraft:stone
execute if score #zs room matches 5 run fill -32 207 -7 -32 207 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -36 -25 207 -36 minecraft:andesite
execute if score #zs room matches 5 run fill -25 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -28 -15 207 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -15 208 -28 -15 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -27 -14 207 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -14 208 -27 -14 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -13 201 -39 -11 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -39 -11 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -25 201 -37 -24 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -25 208 -37 -24 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -36 -24 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -24 208 -36 -24 208 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -27 -16 207 -27 minecraft:stone
execute if score #zs room matches 5 run fill -16 208 -27 -16 208 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -26 -15 207 -26 minecraft:stone
execute if score #zs room matches 5 run fill -15 208 -26 -15 208 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -7 -22 207 -4 minecraft:stone
execute if score #zs room matches 5 run fill -24 208 -7 -22 208 -4 minecraft:podzol
execute if score #zs room matches 5 positioned -24 203 -23 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -37 201 -23 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 5 positioned -39 201 -35 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned -24 202 -15 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned -36 201 -9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -27 202 -8 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 5 positioned -17 201 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -9 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -30 201 -30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -10 201 -22 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -25 202 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -34 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -22 202 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -17 202 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -23 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -14 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -31 201 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -16 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -37 201 -13 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -32 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -20 202 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -14 203 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -38 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -25 202 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -4 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -23 204 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -16 201 -35 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 run setblock -32 208 -6 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -31 208 -8 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -31 208 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -30 208 -7 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -24 209 -37 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -24 209 -7 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -24 209 -6 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -24 209 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -23 209 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -23 209 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -23 209 -4 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -22 209 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 209 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -22 209 -5 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -15 209 -28 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -15 209 -27 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -14 209 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -13 209 -39 minecraft:short_grass keep
execute if score #zs room matches 6 positioned -31 201 -12 run function rlk:room/prop/p_oak
return 6
