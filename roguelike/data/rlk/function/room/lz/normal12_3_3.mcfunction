# 구역 건설 (normal12_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -30 200 -10 -26 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -26 200 -34 -23 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -40 210 -36 -40 210 -31 minecraft:andesite
execute if score #zs room matches 3 run fill -40 202 -27 -40 205 -22 minecraft:granite
execute if score #zs room matches 3 run fill -40 209 -36 -40 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 210 -34 -40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 208 -29 -40 210 -25 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 -34 -21 203 -29 minecraft:andesite
execute if score #zs room matches 3 run fill -21 210 -30 -21 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 201 -29 -21 202 -29 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 204 -30 -21 205 -28 minecraft:andesite
execute if score #zs room matches 3 run fill -21 205 -32 -21 206 -28 minecraft:tuff
execute if score #zs room matches 3 run fill -21 205 -39 -21 208 -36 minecraft:moss_block
execute if score #zs room matches 3 run fill -32 209 -40 -29 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -32 210 -40 -28 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 204 -40 -40 207 -40 minecraft:tuff
execute if score #zs room matches 3 run fill -37 207 -40 -32 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 208 -13 -40 208 -12 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 -9 -40 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 201 -9 -40 203 -5 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 210 -8 -40 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -40 202 -16 -40 204 -16 minecraft:andesite
execute if score #zs room matches 3 run fill -21 204 -6 -21 207 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 206 -5 -21 208 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -21 210 -10 -21 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -27 203 -1 -27 204 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -23 201 -1 -23 202 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -34 201 -1 -33 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -27 201 -1 -26 203 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -26 205 -1 -23 206 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -38 201 -27 -34 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -26 -39 201 -26 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -26 -32 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -34 201 -25 -34 201 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -35 201 -24 -35 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -25 201 -24 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -22 201 -23 -22 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 201 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -18 -36 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -27 201 -15 -27 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -25 -35 201 -25 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -25 -35 202 -25 minecraft:podzol
execute if score #zs room matches 3 run fill -36 201 -24 -36 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -36 202 -24 -36 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -21 -37 201 -20 minecraft:dirt
execute if score #zs room matches 3 run fill -39 202 -21 -37 202 -20 minecraft:podzol
execute if score #zs room matches 3 run fill -38 201 -19 -37 201 -19 minecraft:dirt
execute if score #zs room matches 3 run fill -38 202 -19 -37 202 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -28 -25 205 -28 minecraft:andesite
execute if score #zs room matches 3 run fill -26 206 -28 -25 206 -28 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -29 -25 205 -29 minecraft:stone
execute if score #zs room matches 3 run fill -26 206 -29 -25 206 -29 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -22 -37 207 -22 minecraft:andesite
execute if score #zs room matches 3 run fill -39 208 -22 -37 208 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -25 -37 207 -23 minecraft:stone
execute if score #zs room matches 3 run fill -39 208 -25 -37 208 -23 minecraft:podzol
execute if score #zs room matches 3 run fill -30 186 -40 -21 199 -33 minecraft:stone
execute if score #zs room matches 4 run fill -29 186 -34 -21 199 -32 minecraft:stone
execute if score #zs room matches 5 run fill -29 186 -39 -22 186 -34 minecraft:dirt
execute if score #zs room matches 5 run fill -29 187 -39 -22 188 -34 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -29 189 -39 -22 201 -34 minecraft:air
execute if score #zs room matches 5 run fill -28 186 -33 -22 186 -33 minecraft:dirt
execute if score #zs room matches 5 run fill -28 187 -33 -22 188 -33 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 189 -33 -22 201 -33 minecraft:air
execute if score #zs room matches 5 positioned -33 201 -28 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -29 201 -10 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -35 201 -31 run function rlk:room/prop/p_hay
execute if score #zs room matches 5 positioned -34 201 -34 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -33 201 -37 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 5 positioned -35 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -25 201 -9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -30 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -27 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -32 201 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -31 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -25 202 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -24 202 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -23 201 -5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -30 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -22 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -31 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -33 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 run setblock -39 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -38 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -38 209 -24 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -38 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -37 209 -23 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -37 209 -22 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -25 207 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -28 201 -26 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -32 201 -7 run function rlk:room/prop/p_birch
execute if score #zs room matches 6 positioned -35 201 -11 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 6 positioned -32 201 -32 run function rlk:room/prop/p_oak
execute if score #zs room matches 6 positioned -34 201 -31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -33 201 -29 run function rlk:room/prop/p_grass
return 6
