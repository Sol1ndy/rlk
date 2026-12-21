# 구역 건설 (levelup10_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 7 200 -42 8 200 -39 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 200 -33 2 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 -36 -2 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 13 200 -25 15 200 -24 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -10 200 -30 -8 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -10 200 -39 -8 200 -36 minecraft:gravel
execute if score #zs room matches 4 run fill -20 201 -34 -20 202 -33 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 205 -32 -20 205 -30 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 208 -40 -14 209 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -9 201 -40 -4 201 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -16 207 -40 -15 207 -40 minecraft:moss_block
execute if score #zs room matches 4 run fill -12 209 -21 -12 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 202 -21 -4 204 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -5 201 -21 -1 201 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 -58 0 209 -58 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -48 0 202 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 210 -46 0 210 -42 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 203 -58 19 204 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -54 19 202 -50 minecraft:granite
execute if score #zs room matches 4 run fill 19 201 -54 19 202 -53 minecraft:andesite
execute if score #zs room matches 4 run fill 6 204 -60 9 207 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 2 207 -60 6 209 -60 minecraft:granite
execute if score #zs room matches 4 run fill 15 201 -60 16 203 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 210 -60 7 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -25 19 207 -25 minecraft:andesite
execute if score #zs room matches 4 run fill 19 205 -34 19 206 -34 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 -28 19 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -27 19 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -28 19 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 9 201 -21 11 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 14 210 -21 18 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 204 -21 14 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -56 3 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -54 1 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -54 3 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -54 13 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -51 8 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -51 12 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -50 8 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -49 6 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -49 9 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -48 5 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -48 7 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -47 12 201 -45 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -35 18 201 -35 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -34 15 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -29 -11 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -28 -17 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -28 -13 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -27 -14 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -27 -11 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -26 -15 201 -24 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -26 16 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -23 -16 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -23 18 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -22 -15 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -54 12 201 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 12 202 -54 12 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -54 2 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 -54 2 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -53 1 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 -53 1 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -53 3 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 -53 3 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -53 12 201 -52 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -53 12 202 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -51 5 201 -49 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 -51 5 202 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -34 18 201 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -34 18 202 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -32 16 201 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -32 16 202 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -26 17 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -26 17 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -25 -12 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -25 -12 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -25 18 201 -24 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 -25 18 202 -24 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -24 -13 201 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -24 -13 202 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -23 -15 201 -23 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -23 -15 202 -23 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -55 11 202 -55 minecraft:andesite
execute if score #zs room matches 4 run fill 4 203 -55 11 203 -55 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -54 11 202 -53 minecraft:andesite
execute if score #zs room matches 4 run fill 6 203 -54 11 203 -53 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -32 18 202 -27 minecraft:dirt
execute if score #zs room matches 4 run fill 17 203 -32 18 203 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -26 18 202 -26 minecraft:dirt
execute if score #zs room matches 4 run fill 18 203 -26 18 203 -26 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -54 5 202 -52 minecraft:stone
execute if score #zs room matches 4 run fill 4 203 -54 5 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -52 11 202 -52 minecraft:stone
execute if score #zs room matches 4 run fill 6 203 -52 11 203 -52 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -37 14 205 -37 minecraft:andesite
execute if score #zs room matches 4 run fill 13 206 -37 14 206 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -36 14 205 -36 minecraft:stone
execute if score #zs room matches 4 run fill 13 206 -36 14 206 -36 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -48 11 207 -48 minecraft:andesite
execute if score #zs room matches 4 run fill 11 208 -48 11 208 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -36 5 207 -36 minecraft:andesite
execute if score #zs room matches 4 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -27 -13 207 -27 minecraft:andesite
execute if score #zs room matches 4 run fill -13 208 -27 -13 208 -27 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -59 10 207 -59 minecraft:stone
execute if score #zs room matches 4 run fill 5 208 -59 10 208 -59 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -49 12 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 -49 12 208 -49 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -48 12 207 -48 minecraft:stone
execute if score #zs room matches 4 run fill 12 208 -48 12 208 -48 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -38 5 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 5 208 -38 5 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -37 4 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 4 208 -37 4 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -37 6 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 6 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -27 -12 207 -26 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -27 -12 208 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -26 -13 207 -25 minecraft:stone
execute if score #zs room matches 4 run fill -14 208 -26 -13 208 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -9 186 -40 0 199 -31 minecraft:stone
execute if score #zs room matches 5 run fill -9 186 -32 -3 199 -28 minecraft:stone
execute if score #zs room matches 6 run fill -9 186 -26 -3 199 -21 minecraft:stone
execute if score #zs room matches 7 run fill -8 186 -39 -1 186 -32 minecraft:dirt
execute if score #zs room matches 7 run fill -8 187 -39 -1 188 -32 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 7 run fill -8 189 -39 -1 201 -32 minecraft:air
execute if score #zs room matches 8 run fill -8 186 -31 -4 186 -29 minecraft:dirt
execute if score #zs room matches 8 run fill -8 187 -31 -4 188 -29 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -8 189 -31 -4 201 -29 minecraft:air
execute if score #zs room matches 8 run fill -8 186 -25 -4 186 -22 minecraft:dirt
execute if score #zs room matches 8 run fill -8 187 -25 -4 188 -22 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 8 run fill -8 189 -25 -4 201 -22 minecraft:air
execute if score #zs room matches 8 positioned 9 201 -44 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned 0 201 -32 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned 6 201 -46 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 8 positioned 4 201 -31 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 8 positioned 13 202 -46 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 8 positioned 17 201 -38 run function rlk:room/prop/p_hay
execute if score #zs room matches 8 positioned 2 201 -26 run function rlk:room/prop/p_boulder
execute if score #zs room matches 8 positioned -18 202 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 2 201 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -5 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 10 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 4 201 -44 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -4 201 -26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 2 201 -38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -7 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 5 201 -28 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 7 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -15 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned 12 202 -46 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -1 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -6 201 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned 8 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -7 201 -34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 8 positioned -11 202 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned -3 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 5 201 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned 18 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 8 positioned -10 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 run setblock -14 209 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -13 209 -26 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 5 209 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 5 209 -38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 5 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 5 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 6 209 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 6 209 -37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 8 209 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 9 209 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 10 209 -59 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 12 209 -48 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 13 207 -37 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 13 207 -36 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 14 207 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned 15 201 -40 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned -11 201 -35 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned 13 201 -41 run function rlk:room/prop/p_oak
execute if score #zs room matches 9 positioned 1 201 -28 run function rlk:room/prop/p_oak
return 9
