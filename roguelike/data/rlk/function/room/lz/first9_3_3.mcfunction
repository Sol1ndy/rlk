# 구역 건설 (first9_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -35 200 -28 -33 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -24 200 -31 -20 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 -15 -27 200 -13 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 200 -6 -29 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -12 200 -36 -9 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -31 200 -6 -30 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -23 200 -28 -21 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -40 210 -27 -40 210 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 208 -25 -40 210 -23 minecraft:granite
execute if score #zs room matches 4 run fill -40 209 -34 -40 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 206 -26 -40 206 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 207 -33 -40 210 -31 minecraft:andesite
execute if score #zs room matches 4 run fill -40 203 -26 -40 206 -26 minecraft:granite
execute if score #zs room matches 4 run fill -22 208 -40 -21 209 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 208 -40 -26 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -25 202 -40 -24 203 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 204 -40 -27 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 210 -11 -40 210 -11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -18 -40 209 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 -20 -40 201 -19 minecraft:granite
execute if score #zs room matches 4 run fill -40 210 -8 -40 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -15 -21 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -15 -21 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -22 209 -1 -22 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -37 206 -1 -36 208 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -39 -1 210 -36 minecraft:granite
execute if score #zs room matches 4 run fill -1 208 -29 -1 209 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -13 208 -40 -9 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -5 205 -40 -5 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 201 -40 -17 201 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -7 209 -40 -4 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -3 210 -21 -2 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -4 209 -21 -3 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 203 -21 -16 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -39 -38 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -36 -37 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -35 -38 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -35 -32 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -35 -30 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -34 -35 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -26 -18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -26 -14 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -25 -19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -25 -14 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -24 -20 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -21 -21 201 -21 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -10 -35 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -9 -39 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -9 -33 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -8 -32 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -7 -34 201 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -6 -37 201 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -39 -31 201 -37 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -39 -31 202 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -36 -32 201 -36 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -36 -32 202 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -25 -15 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -25 -15 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -19 202 -24 -19 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 -24 -16 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -16 202 -24 -16 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -17 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -23 -17 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -9 -36 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -9 -36 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -8 -39 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -8 -39 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -8 -34 201 -8 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -8 -34 202 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -7 -37 201 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -7 -37 202 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -6 -38 201 -2 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -6 -38 202 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -7 -38 202 -7 minecraft:dirt
execute if score #zs room matches 5 run fill -38 203 -7 -38 203 -7 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -6 -39 202 -5 minecraft:dirt
execute if score #zs room matches 5 run fill -39 203 -6 -39 203 -5 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -10 -30 205 -9 minecraft:stone
execute if score #zs room matches 5 run fill -31 206 -10 -30 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -38 -8 207 -37 minecraft:andesite
execute if score #zs room matches 5 run fill -11 208 -38 -8 208 -37 minecraft:podzol
execute if score #zs room matches 5 run fill -11 201 -39 -8 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill -11 208 -39 -8 208 -39 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -26 -16 207 -25 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -26 -16 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -25 -18 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -18 208 -25 -18 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -24 -17 207 -24 minecraft:stone
execute if score #zs room matches 5 run fill -17 208 -24 -17 208 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -4 -39 207 -2 minecraft:stone
execute if score #zs room matches 5 run fill -39 208 -4 -39 208 -2 minecraft:podzol
execute if score #zs room matches 5 run fill -12 186 -33 -7 199 -21 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -21 -33 199 -13 minecraft:stone
execute if score #zs room matches 7 run fill -11 186 -32 -8 186 -22 minecraft:dirt
execute if score #zs room matches 7 run fill -11 187 -32 -8 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -11 189 -32 -8 201 -22 minecraft:air
execute if score #zs room matches 8 run fill -39 186 -20 -34 186 -14 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 -20 -34 188 -14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -20 -34 201 -14 minecraft:air
execute if score #zs room matches 8 positioned -22 201 -34 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned -29 201 -12 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -33 201 -25 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned -8 201 -34 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -21 201 -39 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned -30 201 -18 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned -27 201 -35 run function rlk:room/prop/p_crates
execute if score #zs room matches 8 positioned -15 203 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -30 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -26 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -31 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -17 201 -36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -31 202 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -28 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -22 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -24 201 -17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -37 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -35 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -23 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -15 202 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -25 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -33 203 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -37 202 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -28 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -2 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -39 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -28 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -37 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -25 201 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -21 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -18 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -36 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -29 202 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 run setblock -39 209 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -39 209 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -31 207 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -30 207 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -17 209 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -11 209 -39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -10 209 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -9 209 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -8 209 -39 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock -8 209 -37 minecraft:short_grass keep
execute if score #zs room matches 9 positioned -15 201 -33 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -20 201 -31 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -28 201 -25 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 9 positioned -23 201 -26 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -29 201 -23 run function rlk:room/prop/p_oak_big
return 9
