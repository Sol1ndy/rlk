# 구역 건설 (normal0_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 3 200 -12 4 200 -11 minecraft:moss_block
execute if score #zs room matches 4 run fill 2 200 -19 4 200 -18 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 -21 12 200 -18 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -17 200 -38 -13 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -27 14 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -6 200 -25 -2 200 -24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 14 200 -32 15 200 -29 minecraft:moss_block
execute if score #zs room matches 4 run fill 15 200 -24 16 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -4 200 -25 0 200 -24 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -29 -20 204 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 209 -23 -20 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 207 -29 -20 208 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -7 210 -40 -7 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 203 -40 -9 203 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 209 -40 -7 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 206 -40 -11 209 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 202 -21 -13 203 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 209 -21 -10 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -6 206 -21 -6 208 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -10 207 -21 -5 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -16 203 -21 -16 205 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -11 204 -21 -9 205 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 -29 19 206 -26 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 205 -29 19 207 -25 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 201 -28 19 201 -24 minecraft:andesite
execute if score #zs room matches 4 run fill 19 204 -38 19 204 -37 minecraft:andesite
execute if score #zs room matches 4 run fill 15 209 -40 19 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 7 204 -40 7 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 201 -40 11 202 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 10 203 -40 15 203 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 4 209 -40 6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 203 -40 17 206 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -6 0 204 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 -5 0 210 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 207 -11 0 210 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 208 -6 19 210 -2 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -6 19 210 -1 minecraft:granite
execute if score #zs room matches 4 run fill 19 202 -15 19 203 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 205 -1 8 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 5 204 -1 5 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 -1 0 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 14 207 -1 18 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 7 201 -39 8 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -39 13 201 -39 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -38 7 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -38 13 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -35 12 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -33 -12 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -32 -11 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -31 -13 201 -31 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -31 -10 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -25 -12 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -24 -19 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -10 12 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -9 2 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -7 1 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -7 11 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -6 3 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -39 11 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -39 11 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -38 8 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 -38 8 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -38 12 201 -36 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -38 12 202 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -30 -12 201 -29 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -30 -12 202 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -28 -17 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -28 -17 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -12 201 -26 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -28 -12 202 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -26 -15 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -26 -15 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -25 -13 201 -25 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -25 -13 202 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -24 -18 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -24 -18 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -9 11 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -9 11 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -7 3 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -7 3 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -36 4 207 -36 minecraft:andesite
execute if score #zs room matches 4 run fill 3 208 -36 4 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -28 -15 207 -27 minecraft:andesite
execute if score #zs room matches 4 run fill -15 208 -28 -15 208 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -22 -12 207 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -15 208 -22 -12 208 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -37 4 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -37 4 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -28 -16 207 -27 minecraft:stone
execute if score #zs room matches 4 run fill -16 208 -28 -16 208 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -24 -12 207 -23 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -24 -12 208 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -22 -16 207 -22 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -22 -16 208 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -12 186 -40 0 199 -35 minecraft:stone
execute if score #zs room matches 4 run fill -8 186 -30 0 199 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 186 -18 7 199 -12 minecraft:stone
execute if score #zs room matches 5 run fill 9 186 -18 19 199 -12 minecraft:stone
execute if score #zs room matches 6 run fill -11 186 -39 -1 186 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -11 187 -39 -1 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -11 189 -39 -1 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -7 186 -29 -1 186 -22 minecraft:dirt
execute if score #zs room matches 9 run fill -7 187 -29 -1 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill -7 189 -29 -1 201 -22 minecraft:air
execute if score #zs room matches 10 run fill 1 186 -17 6 186 -13 minecraft:dirt
execute if score #zs room matches 10 run fill 1 187 -17 6 188 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 10 run fill 1 189 -17 6 201 -13 minecraft:air
execute if score #zs room matches 11 run fill 10 186 -17 18 186 -13 minecraft:dirt
execute if score #zs room matches 11 run fill 10 187 -17 18 188 -13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 11 run fill 10 189 -17 18 201 -13 minecraft:air
execute if score #zs room matches 11 positioned 9 201 -25 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 11 positioned -8 201 -33 run function rlk:room/prop/p_hay
execute if score #zs room matches 11 positioned 4 201 -24 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 11 positioned -16 201 -34 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 11 positioned 6 203 -9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 17 201 -22 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 11 positioned 11 201 -21 run function rlk:room/prop/p_hay
execute if score #zs room matches 11 positioned 9 201 -19 run function rlk:room/prop/p_lantern
execute if score #zs room matches 11 positioned 7 202 -36 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 11 positioned 0 201 -30 run function rlk:room/prop/p_boulder
execute if score #zs room matches 11 positioned 9 203 -37 run function rlk:room/prop/p_lantern
execute if score #zs room matches 11 positioned 18 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 1 201 -21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned -1 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 18 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 6 201 -27 run function rlk:room/prop/p_litter
execute if score #zs room matches 11 positioned -18 203 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 7 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 11 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 15 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned -1 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -10 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -9 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 5 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 8 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 16 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -7 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 16 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 6 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -4 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned -13 203 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 positioned 16 201 -20 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 11 positioned 6 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 11 positioned 9 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 11 run setblock -17 209 -23 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -16 209 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -16 209 -22 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -15 209 -23 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -15 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -14 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -14 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -13 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -12 209 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -12 209 -22 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 3 209 -37 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock 3 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 4 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock 4 209 -36 minecraft:short_grass keep
execute if score #zs room matches 12 positioned 13 201 -25 run function rlk:room/prop/p_birch
execute if score #zs room matches 12 positioned 3 201 -28 run function rlk:room/prop/p_birch
return 12
