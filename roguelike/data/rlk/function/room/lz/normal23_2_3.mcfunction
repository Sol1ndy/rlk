# 구역 건설 (normal23_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -21 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -19 -21 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -8 200 -5 -7 200 -4 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 -3 -4 200 -2 minecraft:gravel
execute if score #zs room matches 4 run fill -45 200 -11 -44 200 -9 minecraft:gravel
execute if score #zs room matches 4 run fill -41 200 -8 -38 200 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 200 -18 -37 200 -15 minecraft:gravel
execute if score #zs room matches 4 run fill -35 200 -18 -33 200 -15 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -33 200 -7 -31 200 -6 minecraft:moss_block
execute if score #zs room matches 4 run fill -43 200 -8 -40 200 -7 minecraft:gravel
execute if score #zs room matches 4 run fill -29 200 -18 -26 200 -16 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 200 -13 -31 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 209 -7 -60 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 205 -18 -60 205 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 209 -14 -60 209 -14 minecraft:moss_block
execute if score #zs room matches 4 run fill -42 210 -20 -42 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -51 201 -20 -48 203 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -53 206 -20 -49 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -51 210 -20 -50 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -58 210 -20 -58 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -47 210 -20 -44 210 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 202 -1 -56 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -55 202 -1 -51 202 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -44 203 -1 -43 203 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -27 205 -20 -24 206 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -31 208 -20 -30 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -24 209 -20 -21 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -24 209 -1 -23 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -23 210 -1 -21 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -23 204 -1 -23 207 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -26 205 -1 -23 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 209 -1 -23 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 209 -1 -26 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 -18 -1 201 -15 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -19 -1 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 206 -5 -1 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 206 -7 -1 208 -5 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -4 -1 204 -3 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -20 -1 210 -15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 209 -20 -7 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 209 -20 -9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 205 -20 -12 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -12 210 -1 -8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -12 203 -1 -10 205 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -14 209 -1 -9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -21 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -19 -21 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -15 201 -17 -14 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -16 -16 201 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -14 -5 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -13 -51 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -13 -13 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -13 -5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -11 -54 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -11 -51 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -10 -21 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -9 -52 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -9 -24 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -9 -6 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -8 -25 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -8 -21 201 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -8 -7 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -7 -14 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -7 -8 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -26 201 -5 -26 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -2 -24 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -2 -18 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -13 -6 201 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -13 -6 202 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -12 -12 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -12 -12 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -12 -6 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -12 -6 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -11 -52 201 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -53 202 -11 -52 202 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -11 -7 201 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 -11 -7 202 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -10 -8 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 -10 -8 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -9 -9 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 -9 -9 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -8 -22 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -23 202 -8 -22 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -8 -10 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -8 -10 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -7 -24 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -24 202 -7 -24 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -7 -21 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -21 202 -7 -21 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -6 -18 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -6 -18 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -2 -19 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -20 202 -2 -19 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -12 -11 202 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 -12 -11 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -12 -8 202 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -12 -8 203 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -11 -8 202 -11 minecraft:dirt
execute if score #zs room matches 4 run fill -8 203 -11 -8 203 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -10 -11 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -11 203 -10 -11 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -10 -9 202 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -9 203 -10 -9 203 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -9 -10 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -10 203 -9 -10 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -10 -37 206 -9 minecraft:stone
execute if score #zs room matches 4 run fill -38 207 -10 -37 207 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -3 -32 206 -2 minecraft:stone
execute if score #zs room matches 4 run fill -34 207 -3 -32 207 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 -12 -10 207 -10 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 -12 -10 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -11 -11 207 -11 minecraft:stone
execute if score #zs room matches 4 run fill -11 208 -11 -11 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -11 -9 207 -11 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 -11 -9 208 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -11 -5 207 -10 minecraft:stone
execute if score #zs room matches 4 run fill -6 208 -11 -5 208 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -11 -2 207 -9 minecraft:stone
execute if score #zs room matches 4 run fill -2 208 -11 -2 208 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -60 186 -20 -56 199 -10 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -20 -45 199 -14 minecraft:stone
execute if score #zs room matches 4 run fill -12 186 -20 -1 199 -16 minecraft:stone
execute if score #zs room matches 4 run fill -49 186 -12 -45 199 -7 minecraft:stone
execute if score #zs room matches 5 run fill -49 186 -5 -45 199 -1 minecraft:stone
execute if score #zs room matches 6 run fill -59 186 -19 -57 186 -11 minecraft:dirt
execute if score #zs room matches 7 run fill -59 187 -19 -57 188 -11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -59 189 -19 -57 201 -11 minecraft:air
execute if score #zs room matches 8 run fill -48 186 -19 -46 186 -15 minecraft:dirt
execute if score #zs room matches 8 run fill -48 187 -19 -46 188 -15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -48 189 -19 -46 201 -15 minecraft:air
execute if score #zs room matches 8 run fill -11 186 -19 -2 186 -17 minecraft:dirt
execute if score #zs room matches 8 run fill -11 187 -19 -2 188 -17 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -11 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 9 run fill -48 186 -11 -46 186 -8 minecraft:dirt
execute if score #zs room matches 9 run fill -48 187 -11 -46 188 -8 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -48 189 -11 -46 201 -8 minecraft:air
execute if score #zs room matches 9 run fill -48 186 -4 -46 186 -2 minecraft:dirt
execute if score #zs room matches 9 run fill -48 187 -4 -46 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 9 run fill -48 189 -4 -46 201 -2 minecraft:air
execute if score #zs room matches 9 positioned -20 203 -6 run function rlk:room/prop/p_crates
execute if score #zs room matches 9 positioned -52 201 -4 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -20 201 -16 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 9 positioned -23 201 -13 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned -56 201 -11 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 9 positioned -17 201 -11 run function rlk:room/prop/p_hay
execute if score #zs room matches 9 positioned -41 201 -16 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 9 positioned -40 201 -5 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 9 positioned -21 201 -12 run function rlk:room/prop/p_lantern
execute if score #zs room matches 9 positioned -53 203 -11 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 9 positioned -11 201 -4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -21 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 203 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -22 203 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -59 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -22 203 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -11 204 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -37 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -35 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -18 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -11 204 -9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 9 positioned -37 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -5 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -37 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -15 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -47 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -58 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 positioned -7 202 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 9 positioned -31 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 9 run setblock -38 208 -10 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -37 208 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -37 208 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -34 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -34 208 -2 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -33 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -32 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -11 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -10 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -6 209 -11 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -5 209 -10 minecraft:short_grass keep
execute if score #zs room matches 9 run setblock -2 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -2 209 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned -54 201 -5 run function rlk:room/prop/p_oak
return 10
