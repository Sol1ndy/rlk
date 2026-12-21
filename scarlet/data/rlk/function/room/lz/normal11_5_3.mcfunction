# 구역 건설 (normal11_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 3 200 -38 4 200 -37 minecraft:gravel
execute if score #zs room matches 4 run fill 4 200 -36 5 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 10 200 -17 12 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 200 -36 5 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 3 200 -51 4 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 16 200 -48 17 200 -47 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 -36 11 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill 14 200 -15 17 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 14 200 -18 18 200 -15 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 204 -59 0 205 -57 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -54 0 201 -49 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 202 -56 0 204 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -45 0 202 -45 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 -43 19 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -49 19 210 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -51 19 210 -46 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -44 19 202 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -45 19 210 -43 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 16 204 -60 17 207 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 10 202 -60 14 202 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 6 204 -60 7 204 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 17 206 -60 19 206 -60 minecraft:granite
execute if score #zs room matches 4 run fill 3 201 -60 7 203 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 8 203 -60 13 204 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 210 -32 0 210 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 -26 0 202 -25 minecraft:andesite
execute if score #zs room matches 4 run fill 0 203 -35 0 206 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 210 -27 0 210 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 0 209 -24 0 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 204 -26 0 206 -25 minecraft:andesite
execute if score #zs room matches 4 run fill 19 203 -26 19 203 -23 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 206 -30 19 206 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 19 204 -24 19 207 -24 minecraft:granite
execute if score #zs room matches 4 run fill 19 206 -26 19 207 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -33 19 202 -28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 205 -12 0 207 -10 minecraft:andesite
execute if score #zs room matches 4 run fill 0 203 -10 0 203 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 203 -2 0 205 -2 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -16 0 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 202 -12 0 202 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 -5 19 206 -4 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 210 -9 19 210 -7 minecraft:moss_block
execute if score #zs room matches 4 run fill 19 209 -4 19 210 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -1 7 202 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 15 203 -1 18 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 8 206 -1 8 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 17 201 -59 18 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -31 3 201 -30 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -30 5 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -28 5 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -25 8 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -24 9 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -20 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -20 4 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -20 8 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -19 7 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 -9 9 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -8 7 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -8 13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -7 6 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -7 11 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -7 14 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -29 3 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -29 3 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -28 4 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -26 2 201 -21 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -26 2 202 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -25 5 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 -25 5 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -24 4 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -24 4 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 -24 7 201 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 -24 7 202 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -23 8 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 8 202 -23 8 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -10 17 205 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 16 206 -10 17 206 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -10 18 205 -5 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 -10 18 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -8 17 205 -5 minecraft:stone
execute if score #zs room matches 5 run fill 16 206 -8 17 206 -5 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -9 11 206 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 10 207 -9 11 207 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -8 11 206 -8 minecraft:stone
execute if score #zs room matches 5 run fill 10 207 -8 11 207 -8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -26 4 207 -25 minecraft:andesite
execute if score #zs room matches 5 run fill 3 208 -26 4 208 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 2 186 -60 6 199 -52 minecraft:stone
execute if score #zs room matches 5 run fill 11 186 -60 15 199 -55 minecraft:stone
execute if score #zs room matches 6 run fill 11 186 -53 15 199 -49 minecraft:stone
execute if score #zs room matches 6 run fill 2 186 -50 6 199 -40 minecraft:stone
execute if score #zs room matches 7 run fill 11 186 -47 15 199 -40 minecraft:stone
execute if score #zs room matches 7 run fill 3 186 -59 5 186 -53 minecraft:dirt
execute if score #zs room matches 7 run fill 3 187 -59 5 188 -53 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 3 189 -59 5 201 -53 minecraft:air
execute if score #zs room matches 7 run fill 12 186 -59 14 186 -56 minecraft:dirt
execute if score #zs room matches 7 run fill 12 187 -59 14 188 -56 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill 12 189 -59 14 201 -56 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -52 14 186 -50 minecraft:dirt
execute if score #zs room matches 8 run fill 12 187 -52 14 188 -50 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 -52 14 201 -50 minecraft:air
execute if score #zs room matches 8 run fill 3 186 -49 5 186 -41 minecraft:dirt
execute if score #zs room matches 8 run fill 3 187 -49 5 188 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 3 189 -49 5 201 -41 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -46 14 186 -41 minecraft:dirt
execute if score #zs room matches 8 run fill 12 187 -46 14 188 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill 12 189 -46 14 201 -41 minecraft:air
execute if score #zs room matches 8 positioned 1 203 -23 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 6 201 -40 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned 11 201 -15 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 11 201 -12 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 18 201 -29 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned 18 201 -18 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 9 201 -38 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 8 positioned 8 201 -13 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned 7 201 -17 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned 2 203 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 13 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 5 201 -44 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 1 203 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 8 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 16 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 16 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 9 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 4 201 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 9 201 -54 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 8 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 16 201 -43 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 6 201 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 9 201 -37 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 7 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 8 201 -52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 15 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 2 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 4 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 7 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 3 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock 3 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 4 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 10 208 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 208 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 11 208 -8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 16 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 16 207 -8 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 16 207 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 16 207 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 17 207 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 17 207 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 17 207 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 18 207 -10 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -9 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 18 207 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 18 207 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 18 207 -5 minecraft:short_grass keep
execute if score #zs room matches 9 positioned 12 201 -20 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned 14 201 -18 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 9 positioned 12 202 -5 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned 13 201 -21 run function rlk:room/prop/p_grass
return 9
