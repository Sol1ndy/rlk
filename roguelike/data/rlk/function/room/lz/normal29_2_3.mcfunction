# 구역 건설 (normal29_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -49 200 -15 -47 200 -14 minecraft:gravel
execute if score #zs room matches 3 run fill -57 200 -17 -55 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -51 200 -16 -50 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -29 200 -3 -26 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -26 200 -12 -23 200 -10 minecraft:gravel
execute if score #zs room matches 3 run fill -30 200 -6 -29 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -30 200 -7 -29 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -40 200 -9 -39 200 -6 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -60 201 -20 -60 201 -17 minecraft:moss_block
execute if score #zs room matches 3 run fill -60 205 -6 -60 207 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 205 -9 -60 207 -4 minecraft:andesite
execute if score #zs room matches 3 run fill -60 209 -15 -60 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 201 -20 -41 203 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -43 203 -20 -42 204 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -60 206 -20 -55 207 -20 minecraft:granite
execute if score #zs room matches 3 run fill -52 209 -20 -47 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -49 201 -20 -49 201 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 208 -20 -41 208 -20 minecraft:granite
execute if score #zs room matches 3 run fill -57 201 -1 -56 201 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -58 210 -1 -53 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -54 203 -1 -52 203 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -45 202 -1 -45 202 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 206 -16 -21 207 -13 minecraft:andesite
execute if score #zs room matches 3 run fill -21 209 -14 -21 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -21 207 -14 -21 208 -11 minecraft:andesite
execute if score #zs room matches 3 run fill -21 201 -12 -21 203 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 208 -10 -21 208 -10 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 206 -17 -21 207 -14 minecraft:moss_block
execute if score #zs room matches 3 run fill -28 203 -20 -24 203 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -20 -35 203 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -35 206 -20 -32 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -23 208 -20 -23 210 -20 minecraft:granite
execute if score #zs room matches 3 run fill -35 201 -1 -34 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -31 210 -1 -28 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -35 207 -1 -30 209 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -1 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 -19 -41 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -24 201 -18 -24 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -17 -23 201 -17 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -14 -59 201 -4 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -14 -27 201 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -32 201 -10 -31 201 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -28 201 -10 -27 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -31 201 -9 -31 201 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -47 201 -11 -46 205 -11 minecraft:andesite
execute if score #zs room matches 3 run fill -47 206 -11 -46 206 -11 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -10 -46 205 -10 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -10 -46 206 -10 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -9 -47 205 -9 minecraft:stone
execute if score #zs room matches 3 run fill -48 206 -9 -47 206 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -10 -29 206 -9 minecraft:stone
execute if score #zs room matches 3 run fill -30 207 -10 -29 207 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -39 201 -19 -39 207 -19 minecraft:andesite
execute if score #zs room matches 3 run fill -39 208 -19 -39 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -30 201 -2 -30 207 -2 minecraft:andesite
execute if score #zs room matches 3 run fill -30 208 -2 -30 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -19 -40 207 -19 minecraft:stone
execute if score #zs room matches 3 run fill -42 208 -19 -40 208 -19 minecraft:podzol
execute if score #zs room matches 3 run fill -33 201 -2 -31 207 -2 minecraft:stone
execute if score #zs room matches 3 run fill -33 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -57 186 -20 -52 199 -15 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -13 -52 199 -9 minecraft:stone
execute if score #zs room matches 4 run fill -57 186 -7 -52 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -47 186 -5 -40 199 -1 minecraft:stone
execute if score #zs room matches 5 run fill -56 186 -19 -53 186 -16 minecraft:dirt
execute if score #zs room matches 5 run fill -56 187 -19 -53 188 -16 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 189 -19 -53 201 -16 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -12 -53 186 -10 minecraft:dirt
execute if score #zs room matches 6 run fill -56 187 -12 -53 188 -10 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -12 -53 201 -10 minecraft:air
execute if score #zs room matches 6 run fill -56 186 -6 -53 186 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -56 187 -6 -53 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -56 189 -6 -53 201 -2 minecraft:air
execute if score #zs room matches 6 run fill -46 186 -4 -41 186 -2 minecraft:dirt
execute if score #zs room matches 6 run fill -46 187 -4 -41 188 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -46 189 -4 -41 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -37 201 -5 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned -47 201 -19 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -33 202 -13 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -50 201 -5 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned -47 201 -15 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned -52 201 -19 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned -38 201 -17 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned -51 201 -14 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned -56 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -26 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -59 202 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -52 201 -14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -30 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -40 201 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -37 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -47 201 -19 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned -39 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned -54 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -32 202 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -45 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -46 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned -45 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -45 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -50 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned -23 201 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 run setblock -48 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -48 207 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 207 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -47 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -46 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -42 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -33 209 -2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -32 209 -2 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -31 209 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -30 208 -9 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock -29 208 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock -29 208 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned -34 201 -6 run function rlk:room/prop/p_oak_big
return 7
