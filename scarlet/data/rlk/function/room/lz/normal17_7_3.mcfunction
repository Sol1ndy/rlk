# 구역 건설 (normal17_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 214 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 214 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 214 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -1 213 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 214 -39 -1 214 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -40 19 214 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 214 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 214 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -39 18 213 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 214 -39 18 214 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 1 205 -28 3 205 -27 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -14 205 -33 -10 205 -32 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -14 205 -26 -12 205 -25 minecraft:gravel
execute if score #zs room matches 3 run fill 8 205 -39 12 205 -37 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 214 -35 -20 215 -31 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 215 -28 -20 215 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 215 -38 -20 215 -37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 208 -38 -20 208 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -18 202 -40 -18 203 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -17 205 -40 -12 207 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -8 207 -40 -3 210 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -11 213 -40 -11 214 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 210 -40 -16 210 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -16 214 -40 -15 215 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -13 214 -21 -11 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 203 -21 -4 204 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 215 -21 -2 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 212 -21 -12 212 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -15 204 -21 -12 205 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -2 215 -21 -2 215 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 203 -32 19 203 -28 minecraft:andesite
execute if score #zs room matches 3 run fill 19 213 -40 19 215 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 19 206 -35 19 207 -30 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 -37 19 201 -35 minecraft:andesite
execute if score #zs room matches 3 run fill 19 212 -40 19 215 -39 minecraft:tuff
execute if score #zs room matches 3 run fill 4 215 -40 8 215 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 210 -40 14 210 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 10 205 -40 12 206 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 13 214 -40 18 215 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 6 206 -40 7 206 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 10 214 -40 15 215 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 204 -21 6 204 -21 minecraft:andesite
execute if score #zs room matches 3 run fill 11 207 -21 13 207 -21 minecraft:andesite
execute if score #zs room matches 3 run fill 0 204 -21 0 207 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 9 213 -21 11 215 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 16 205 -21 17 208 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 14 213 -21 18 215 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 215 -40 -20 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 215 -40 -1 215 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 215 -21 -1 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 215 -39 -1 215 -22 minecraft:air
execute if score #zs room matches 3 run fill 19 215 -40 19 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 215 -40 18 215 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 215 -21 18 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 215 -39 18 215 -22 minecraft:air
execute if score #zs room matches 3 run fill -19 201 -39 18 204 -38 minecraft:dirt
execute if score #zs room matches 3 run fill -19 205 -39 18 205 -38 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -37 -8 204 -37 minecraft:dirt
execute if score #zs room matches 3 run fill -19 205 -37 -8 205 -37 minecraft:podzol
execute if score #zs room matches 3 run fill -2 201 -37 18 204 -37 minecraft:dirt
execute if score #zs room matches 3 run fill -2 205 -37 18 205 -37 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -36 -9 204 -31 minecraft:dirt
execute if score #zs room matches 3 run fill -19 205 -36 -9 205 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -36 7 204 -27 minecraft:dirt
execute if score #zs room matches 3 run fill -1 205 -36 7 205 -27 minecraft:podzol
execute if score #zs room matches 3 run fill 10 201 -36 18 204 -32 minecraft:dirt
execute if score #zs room matches 3 run fill 10 205 -36 18 205 -32 minecraft:podzol
execute if score #zs room matches 3 run fill -4 201 -34 -2 204 -22 minecraft:dirt
execute if score #zs room matches 3 run fill -4 205 -34 -2 205 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 8 201 -34 9 204 -33 minecraft:dirt
execute if score #zs room matches 3 run fill 8 205 -34 9 205 -33 minecraft:podzol
execute if score #zs room matches 3 run fill -7 201 -33 -5 204 -22 minecraft:dirt
execute if score #zs room matches 3 run fill -7 205 -33 -5 205 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -8 201 -31 -8 204 -22 minecraft:dirt
execute if score #zs room matches 3 run fill -8 205 -31 -8 205 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 12 201 -31 18 204 -31 minecraft:dirt
execute if score #zs room matches 3 run fill 12 205 -31 18 205 -31 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -30 -17 204 -30 minecraft:dirt
execute if score #zs room matches 3 run fill -19 205 -30 -17 205 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -11 201 -30 -9 204 -30 minecraft:dirt
execute if score #zs room matches 3 run fill -11 205 -30 -9 205 -30 minecraft:podzol
execute if score #zs room matches 3 run fill 13 201 -30 18 204 -30 minecraft:dirt
execute if score #zs room matches 3 run fill 13 205 -30 18 205 -30 minecraft:podzol
execute if score #zs room matches 3 run fill -19 201 -29 -18 204 -22 minecraft:dirt
execute if score #zs room matches 3 run fill -19 205 -29 -18 205 -22 minecraft:podzol
execute if score #zs room matches 3 run fill -10 201 -29 -9 204 -22 minecraft:dirt
execute if score #zs room matches 3 run fill -10 205 -29 -9 205 -22 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -29 18 204 -29 minecraft:dirt
execute if score #zs room matches 3 run fill 16 205 -29 18 205 -29 minecraft:podzol
execute if score #zs room matches 3 run fill 17 201 -28 18 204 -28 minecraft:dirt
execute if score #zs room matches 3 run fill 17 205 -28 18 205 -28 minecraft:podzol
execute if score #zs room matches 3 run fill 18 201 -27 18 204 -23 minecraft:dirt
execute if score #zs room matches 3 run fill 18 205 -27 18 205 -23 minecraft:podzol
execute if score #zs room matches 3 run fill -16 201 -26 -11 204 -22 minecraft:dirt
execute if score #zs room matches 4 run fill -16 205 -26 -11 205 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -1 201 -26 4 204 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -1 205 -26 4 205 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -25 3 204 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -1 205 -25 3 205 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -24 -17 204 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -17 205 -24 -17 205 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -23 4 204 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 4 205 -23 4 205 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -22 6 204 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 5 205 -22 6 205 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -37 -3 205 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -7 206 -37 -3 206 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -36 -8 205 -32 minecraft:dirt
execute if score #zs room matches 6 run fill -8 206 -36 -8 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -36 -2 205 -35 minecraft:dirt
execute if score #zs room matches 6 run fill -2 206 -36 -2 206 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -34 -5 205 -34 minecraft:dirt
execute if score #zs room matches 6 run fill -7 206 -34 -5 206 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -32 9 205 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 8 206 -32 9 206 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -31 11 205 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 10 206 -31 11 206 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -30 -12 205 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -16 206 -30 -12 206 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 -30 8 205 -27 minecraft:dirt
execute if score #zs room matches 7 run fill 8 206 -30 8 206 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 -30 12 205 -28 minecraft:dirt
execute if score #zs room matches 7 run fill 12 206 -30 12 206 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 -29 -17 205 -25 minecraft:dirt
execute if score #zs room matches 7 run fill -17 206 -29 -17 206 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -29 -11 205 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -11 206 -29 -11 206 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -29 11 205 -29 minecraft:dirt
execute if score #zs room matches 7 run fill 11 206 -29 11 206 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -29 15 205 -28 minecraft:dirt
execute if score #zs room matches 7 run fill 13 206 -29 15 206 -28 minecraft:podzol
execute if score #zs room matches 7 run fill 16 201 -28 16 205 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 16 206 -28 16 206 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -27 17 205 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 17 206 -27 17 206 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 -26 7 205 -26 minecraft:dirt
execute if score #zs room matches 7 run fill 5 206 -26 7 206 -26 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -25 5 205 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 4 206 -25 5 206 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -24 6 205 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 6 206 -24 6 206 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 -24 10 205 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 10 206 -24 10 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 5 201 -23 5 205 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 5 206 -23 5 206 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 -23 9 205 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 7 206 -23 9 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -22 13 205 -22 minecraft:dirt
execute if score #zs room matches 7 run fill 11 206 -22 13 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -30 9 206 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 9 207 -30 9 207 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 -29 10 206 -25 minecraft:dirt
execute if score #zs room matches 7 run fill 10 207 -29 10 207 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -28 11 206 -27 minecraft:dirt
execute if score #zs room matches 7 run fill 11 207 -28 11 207 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 -27 15 206 -27 minecraft:dirt
execute if score #zs room matches 7 run fill 12 207 -27 15 207 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 -26 8 206 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 8 207 -26 8 207 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -26 15 206 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 13 207 -26 15 207 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -25 7 206 -25 minecraft:dirt
execute if score #zs room matches 7 run fill 6 207 -25 7 207 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 7 201 -24 7 206 -24 minecraft:dirt
execute if score #zs room matches 7 run fill 7 207 -24 7 207 -24 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -24 12 206 -23 minecraft:dirt
execute if score #zs room matches 7 run fill 11 207 -24 12 207 -23 minecraft:podzol
execute if score #zs room matches 7 run fill 8 201 -36 9 211 -35 minecraft:stone
execute if score #zs room matches 7 run fill 8 212 -36 9 212 -35 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -26 11 212 -25 minecraft:andesite
execute if score #zs room matches 7 run fill 11 213 -26 11 213 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 -26 12 212 -25 minecraft:stone
execute if score #zs room matches 7 run fill 12 213 -26 12 213 -25 minecraft:podzol
execute if score #zs room matches 7 run fill 14 201 -22 18 212 -22 minecraft:stone
execute if score #zs room matches 7 run fill 14 213 -22 18 213 -22 minecraft:podzol
execute if score #zs room matches 7 positioned -12 206 -35 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 7 positioned -10 206 -31 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 7 positioned -14 206 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -18 206 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 4 206 -36 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 1 206 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -7 207 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 14 206 -33 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 9 208 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 0 206 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 208 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -17 206 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 11 208 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -15 206 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 13 206 -31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 3 206 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 8 213 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 8 213 -35 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 213 -36 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 9 213 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 11 214 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 214 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 214 -25 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 14 214 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 17 214 -22 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 18 214 -22 minecraft:short_grass keep
execute if score #zs room matches 8 positioned -6 207 -35 run function rlk:room/prop/p_lantern
execute if score #zs room matches 8 positioned 12 206 -36 run function rlk:room/prop/p_pillar_ruin
return 8
