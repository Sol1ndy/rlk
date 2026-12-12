# 구역 건설 (normal21_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 0 18 208 18 minecraft:air
execute if score #zs room matches 4 run fill 0 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -15 200 7 -14 200 9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 15 200 2 17 200 5 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -13 200 9 -11 200 10 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 13 200 13 16 200 14 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 5 200 11 6 200 13 minecraft:moss_block
execute if score #zs room matches 5 run fill -35 200 12 -33 200 15 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 200 12 -26 200 13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 0 200 0 2 200 1 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 5 200 -17 9 200 -15 minecraft:gravel
execute if score #zs room matches 5 run fill -31 200 16 -29 200 18 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 208 14 -40 210 17 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 13 -40 201 16 minecraft:granite
execute if score #zs room matches 5 run fill -40 201 14 -40 202 18 minecraft:andesite
execute if score #zs room matches 5 run fill -30 210 0 -25 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 208 0 -40 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 201 0 -34 202 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 210 0 -35 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -30 201 0 -27 201 0 minecraft:andesite
execute if score #zs room matches 5 run fill -30 201 0 -25 203 0 minecraft:andesite
execute if score #zs room matches 5 run fill -28 205 19 -23 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -25 201 19 -24 201 19 minecraft:andesite
execute if score #zs room matches 5 run fill -26 202 19 -22 204 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -38 202 19 -37 205 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -33 201 19 -33 202 19 minecraft:andesite
execute if score #zs room matches 5 run fill -26 210 19 -23 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -5 210 0 -2 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -15 209 0 -13 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -8 201 0 -8 202 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 207 0 -4 207 0 minecraft:moss_block
execute if score #zs room matches 5 run fill -18 209 19 -14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -8 202 19 -4 204 19 minecraft:andesite
execute if score #zs room matches 5 run fill -10 208 19 -7 209 19 minecraft:andesite
execute if score #zs room matches 5 run fill -6 206 19 -6 207 19 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 206 19 -20 209 19 minecraft:granite
execute if score #zs room matches 5 run fill 0 203 -20 0 203 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 -13 0 210 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill 0 210 -14 0 210 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 19 206 -17 19 207 -17 minecraft:moss_block
execute if score #zs room matches 5 run fill 19 210 -18 19 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 204 -6 19 204 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 19 209 -8 19 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 19 209 -8 19 210 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 205 -20 1 205 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 17 209 -20 18 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 19 210 4 19 210 7 minecraft:andesite
execute if score #zs room matches 5 run fill 19 201 13 19 201 18 minecraft:andesite
execute if score #zs room matches 5 run fill 8 209 19 10 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 1 210 19 1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 2 202 19 4 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill 15 202 19 18 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 14 201 19 14 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -20 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 18 minecraft:air
execute if score #zs room matches 5 run fill 3 201 -18 3 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -16 2 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -14 1 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -14 12 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -13 12 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -11 4 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -11 11 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -10 9 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -2 201 1 -2 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 2 6 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 3 -20 201 11 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 3 -8 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 3 6 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 4 -21 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 4 -18 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -8 201 4 -7 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 4 4 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 5 -23 201 9 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 5 -17 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 5 -4 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 6 -29 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -5 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 6 3 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 6 5 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 7 -33 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 7 -28 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 7 -24 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -19 201 7 -19 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 7 1 201 7 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 8 -28 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 9 -34 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 9 -17 201 9 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 10 -18 201 10 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 11 -29 201 11 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 12 18 201 18 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -13 6 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 4 202 -13 6 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -13 10 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 9 202 -13 10 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -11 9 201 -11 minecraft:dirt
execute if score #zs room matches 6 run fill 5 202 -11 9 202 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 1 -3 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -7 202 1 -3 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 2 -2 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -2 202 2 -2 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 3 4 201 3 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 3 4 202 3 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 4 -3 201 4 minecraft:dirt
execute if score #zs room matches 6 run fill -6 202 4 -3 202 4 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 4 3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 4 3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 5 -3 201 5 minecraft:dirt
execute if score #zs room matches 6 run fill -3 202 5 -3 202 5 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 6 1 201 6 minecraft:dirt
execute if score #zs room matches 6 run fill -1 202 6 1 202 6 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 7 -30 201 8 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 7 -30 202 8 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 8 -33 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 8 -33 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 8 -29 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 8 -29 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 9 -32 201 10 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 9 -32 202 10 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 8 7 205 10 minecraft:andesite
execute if score #zs room matches 6 run fill 7 206 8 7 206 10 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 9 6 205 9 minecraft:andesite
execute if score #zs room matches 6 run fill 6 206 9 6 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 9 8 205 9 minecraft:andesite
execute if score #zs room matches 6 run fill 8 206 9 8 206 9 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 1 -8 206 1 minecraft:andesite
execute if score #zs room matches 6 run fill -12 207 1 -8 207 1 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 2 -10 206 2 minecraft:andesite
execute if score #zs room matches 6 run fill -12 207 2 -10 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 6 -16 206 7 minecraft:andesite
execute if score #zs room matches 6 run fill -17 207 6 -16 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 7 -34 206 7 minecraft:andesite
execute if score #zs room matches 6 run fill -35 207 7 -34 207 7 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 7 -18 206 8 minecraft:andesite
execute if score #zs room matches 6 run fill -18 207 7 -18 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 8 -17 206 8 minecraft:andesite
execute if score #zs room matches 6 run fill -17 207 8 -17 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 2 -8 206 2 minecraft:stone
execute if score #zs room matches 6 run fill -9 207 2 -8 207 2 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 8 -34 206 8 minecraft:stone
execute if score #zs room matches 6 run fill -35 207 8 -34 207 8 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 14 -17 207 15 minecraft:andesite
execute if score #zs room matches 6 run fill -18 208 14 -17 208 15 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -13 8 207 -12 minecraft:stone
execute if score #zs room matches 6 run fill 7 208 -13 8 208 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 9 -30 207 10 minecraft:stone
execute if score #zs room matches 6 run fill -31 208 9 -30 208 10 minecraft:podzol
execute if score #zs room matches 6 run fill 0 186 -7 6 199 0 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 -1 16 199 5 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 7 16 199 12 minecraft:stone
execute if score #zs room matches 8 run fill 11 186 14 16 199 19 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -6 5 186 -1 minecraft:dirt
execute if score #zs room matches 8 run fill 1 187 -6 5 188 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 1 189 -6 5 201 -1 minecraft:air
execute if score #zs room matches 8 run fill 12 186 0 15 186 4 minecraft:dirt
execute if score #zs room matches 8 run fill 12 187 0 15 188 4 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 0 15 201 4 minecraft:air
execute if score #zs room matches 9 run fill 12 186 8 15 186 11 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 8 15 188 11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 8 15 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 15 186 18 minecraft:dirt
execute if score #zs room matches 9 run fill 12 187 15 15 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill 12 189 15 15 201 18 minecraft:air
execute if score #zs room matches 9 positioned -12 201 15 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 12 201 -11 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned -5 201 17 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned 7 201 4 run function rlk:room/prop/p_boulder
execute if score #zs room matches 9 positioned 9 201 1 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned 9 201 14 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned 4 201 14 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned 1 202 8 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned -2 203 3 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned -22 201 16 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned -5 203 1 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned 6 201 18 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned 16 201 -9 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 9 positioned -28 201 15 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -2 202 7 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned 15 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 11 202 -10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -17 201 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 4 201 -1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -14 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -21 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -9 202 3 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 0 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 10 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 1 202 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 10 201 -1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -16 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 1 201 1 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -27 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -7 202 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned 12 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -7 201 10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 16 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned 15 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -15 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -37 201 10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -20 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 3 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -11 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -3 202 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -23 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 2 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned 8 201 -1 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -35 208 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -35 208 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -34 208 8 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -31 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -18 209 15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -17 208 7 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -17 208 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -17 209 15 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -16 208 6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -12 208 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -11 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -10 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -9 208 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -8 208 1 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -8 208 2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 6 207 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 209 -13 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 209 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 207 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 7 207 9 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock 7 207 10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 -13 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 209 -12 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock 8 207 9 minecraft:short_grass keep
execute if score #zs room matches 10 positioned -32 201 15 run function rlk:room/prop/p_oak
execute if score #zs room matches 10 positioned -12 201 5 run function rlk:room/prop/p_oak
execute if score #zs room matches 10 positioned -14 201 4 run function rlk:room/prop/p_wildflower
return 10
