# 구역 건설 (levelup4_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 19 215 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 215 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 214 -59 18 214 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 0 201 -40 19 215 -21 minecraft:stone
execute if score #zs room matches 6 run fill 1 201 -40 18 215 -22 minecraft:air
execute if score #zs room matches 7 run fill 1 214 -40 18 214 -22 minecraft:light[level=15]
execute if score #zs room matches 8 run fill 9 205 -59 10 205 -56 minecraft:coarse_dirt
execute if score #zs room matches 9 run fill 12 205 -37 14 205 -36 minecraft:coarse_dirt
execute if score #zs room matches 10 run fill 10 205 -42 12 205 -41 minecraft:gravel
execute if score #zs room matches 10 run fill 1 205 -59 4 205 -58 minecraft:rooted_dirt
execute if score #zs room matches 10 run fill 6 205 -24 9 205 -23 minecraft:coarse_dirt
execute if score #zs room matches 10 run fill 8 205 -57 9 205 -55 minecraft:gravel
execute if score #zs room matches 10 run fill 14 205 -42 15 205 -39 minecraft:gravel
execute if score #zs room matches 10 run fill 3 205 -42 4 205 -40 minecraft:rooted_dirt
execute if score #zs room matches 10 run fill 0 209 -53 0 212 -52 minecraft:moss_block
execute if score #zs room matches 10 run fill 0 213 -55 0 213 -53 minecraft:andesite
execute if score #zs room matches 10 run fill 0 209 -57 0 210 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 10 run fill 19 215 -42 19 215 -41 minecraft:tuff
execute if score #zs room matches 10 run fill 19 215 -52 19 215 -48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 19 214 -47 19 215 -44 minecraft:moss_block
execute if score #zs room matches 10 run fill 19 215 -59 19 215 -59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 6 214 -60 10 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 13 214 -60 16 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 5 214 -60 9 215 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 17 210 -60 19 210 -60 minecraft:andesite
execute if score #zs room matches 10 run fill 12 213 -60 13 213 -60 minecraft:moss_block
execute if score #zs room matches 10 run fill 10 210 -60 13 212 -60 minecraft:andesite
execute if score #zs room matches 10 run fill 0 202 -39 0 202 -35 minecraft:andesite
execute if score #zs room matches 10 run fill 0 203 -40 0 206 -40 minecraft:granite
execute if score #zs room matches 10 run fill 0 212 -36 0 215 -33 minecraft:andesite
execute if score #zs room matches 10 run fill 0 214 -25 0 214 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 10 run fill 0 203 -32 0 203 -31 minecraft:andesite
execute if score #zs room matches 10 run fill 0 204 -28 0 205 -24 minecraft:andesite
execute if score #zs room matches 10 run fill 19 214 -22 19 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 19 208 -32 19 211 -30 minecraft:cobblestone
execute if score #zs room matches 10 run fill 19 211 -30 19 213 -30 minecraft:andesite
execute if score #zs room matches 10 run fill 19 204 -40 19 206 -37 minecraft:tuff
execute if score #zs room matches 10 run fill 19 204 -35 19 204 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 10 run fill 19 209 -22 19 211 -22 minecraft:andesite
execute if score #zs room matches 10 run fill 7 215 -21 7 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 13 214 -21 17 215 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 10 run fill 12 214 -21 15 215 -21 minecraft:moss_block
execute if score #zs room matches 10 run fill 1 201 -59 18 204 -57 minecraft:dirt
execute if score #zs room matches 10 run fill 1 205 -59 18 205 -57 minecraft:podzol
execute if score #zs room matches 10 run fill 1 201 -56 3 204 -56 minecraft:dirt
execute if score #zs room matches 10 run fill 1 205 -56 3 205 -56 minecraft:podzol
execute if score #zs room matches 10 run fill 5 201 -56 18 204 -56 minecraft:dirt
execute if score #zs room matches 10 run fill 5 205 -56 18 205 -56 minecraft:podzol
execute if score #zs room matches 10 run fill 1 201 -55 2 204 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 1 205 -55 2 205 -53 minecraft:podzol
execute if score #zs room matches 10 run fill 6 201 -55 18 204 -54 minecraft:dirt
execute if score #zs room matches 10 run fill 6 205 -55 18 205 -54 minecraft:podzol
execute if score #zs room matches 10 run fill 3 201 -54 3 204 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 3 205 -54 3 205 -53 minecraft:podzol
execute if score #zs room matches 10 run fill 5 201 -54 5 204 -54 minecraft:dirt
execute if score #zs room matches 10 run fill 5 205 -54 5 205 -54 minecraft:podzol
execute if score #zs room matches 10 run fill 9 201 -53 18 204 -53 minecraft:dirt
execute if score #zs room matches 10 run fill 9 205 -53 18 205 -53 minecraft:podzol
execute if score #zs room matches 10 run fill 1 201 -52 1 204 -52 minecraft:dirt
execute if score #zs room matches 10 run fill 1 205 -52 1 205 -52 minecraft:podzol
execute if score #zs room matches 10 run fill 11 201 -52 18 204 -52 minecraft:dirt
execute if score #zs room matches 10 run fill 11 205 -52 18 205 -52 minecraft:podzol
execute if score #zs room matches 10 run fill 12 201 -51 18 204 -50 minecraft:dirt
execute if score #zs room matches 10 run fill 12 205 -51 18 205 -50 minecraft:podzol
execute if score #zs room matches 10 run fill 13 201 -49 18 204 -37 minecraft:dirt
execute if score #zs room matches 10 run fill 13 205 -49 18 205 -37 minecraft:podzol
execute if score #zs room matches 10 run fill 6 201 -44 12 204 -36 minecraft:dirt
execute if score #zs room matches 11 run fill 6 205 -44 12 205 -36 minecraft:podzol
execute if score #zs room matches 12 run fill 3 201 -43 5 204 -22 minecraft:dirt
execute if score #zs room matches 13 run fill 3 205 -43 5 205 -22 minecraft:podzol
execute if score #zs room matches 14 run fill 1 201 -42 1 204 -22 minecraft:dirt
execute if score #zs room matches 15 run fill 1 205 -42 1 205 -22 minecraft:podzol
execute if score #zs room matches 16 run fill 2 201 -41 2 204 -22 minecraft:dirt
execute if score #zs room matches 17 run fill 2 205 -41 2 205 -22 minecraft:podzol
execute if score #zs room matches 18 run fill 13 201 -36 14 204 -36 minecraft:dirt
execute if score #zs room matches 19 run fill 13 205 -36 14 205 -36 minecraft:podzol
execute if score #zs room matches 20 run fill 16 201 -36 18 204 -28 minecraft:dirt
execute if score #zs room matches 21 run fill 16 205 -36 18 205 -28 minecraft:podzol
execute if score #zs room matches 22 run fill 6 201 -35 6 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 6 205 -35 6 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 7 201 -32 7 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 7 205 -32 7 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 15 201 -32 15 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 15 205 -32 15 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -31 8 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 8 205 -31 8 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 14 201 -31 14 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 14 205 -31 14 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 9 201 -30 9 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 9 205 -30 9 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 13 201 -30 13 204 -30 minecraft:dirt
execute if score #zs room matches 23 run fill 13 205 -30 13 205 -30 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -28 10 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 8 205 -28 10 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 17 201 -27 18 204 -26 minecraft:dirt
execute if score #zs room matches 23 run fill 17 205 -27 18 205 -26 minecraft:podzol
execute if score #zs room matches 23 run fill 18 201 -25 18 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 18 205 -25 18 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 17 201 -22 17 204 -22 minecraft:dirt
execute if score #zs room matches 23 run fill 17 205 -22 17 205 -22 minecraft:podzol
execute if score #zs room matches 23 run fill 4 201 -53 8 205 -52 minecraft:dirt
execute if score #zs room matches 23 run fill 4 206 -53 8 206 -52 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -52 3 205 -50 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -52 3 206 -50 minecraft:podzol
execute if score #zs room matches 23 run fill 9 201 -52 10 205 -50 minecraft:dirt
execute if score #zs room matches 23 run fill 9 206 -52 10 206 -50 minecraft:podzol
execute if score #zs room matches 23 run fill 1 201 -51 1 205 -43 minecraft:dirt
execute if score #zs room matches 23 run fill 1 206 -51 1 206 -43 minecraft:podzol
execute if score #zs room matches 23 run fill 4 201 -51 4 205 -51 minecraft:dirt
execute if score #zs room matches 23 run fill 4 206 -51 4 206 -51 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -51 8 205 -51 minecraft:dirt
execute if score #zs room matches 23 run fill 8 206 -51 8 206 -51 minecraft:podzol
execute if score #zs room matches 23 run fill 11 201 -51 11 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 11 206 -51 11 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -49 2 205 -49 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -49 2 206 -49 minecraft:podzol
execute if score #zs room matches 23 run fill 10 201 -49 10 205 -49 minecraft:dirt
execute if score #zs room matches 23 run fill 10 206 -49 10 206 -49 minecraft:podzol
execute if score #zs room matches 23 run fill 12 201 -49 12 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 12 206 -49 12 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 2 201 -45 2 205 -42 minecraft:dirt
execute if score #zs room matches 23 run fill 2 206 -45 2 206 -42 minecraft:podzol
execute if score #zs room matches 23 run fill 6 201 -45 10 205 -45 minecraft:dirt
execute if score #zs room matches 23 run fill 6 206 -45 10 206 -45 minecraft:podzol
execute if score #zs room matches 23 run fill 3 201 -44 5 205 -44 minecraft:dirt
execute if score #zs room matches 23 run fill 3 206 -44 5 206 -44 minecraft:podzol
execute if score #zs room matches 23 run fill 15 201 -36 15 205 -33 minecraft:dirt
execute if score #zs room matches 23 run fill 15 206 -36 15 206 -33 minecraft:podzol
execute if score #zs room matches 23 run fill 7 201 -35 14 205 -35 minecraft:dirt
execute if score #zs room matches 23 run fill 7 206 -35 14 206 -35 minecraft:podzol
execute if score #zs room matches 23 run fill 7 201 -34 7 205 -33 minecraft:dirt
execute if score #zs room matches 23 run fill 7 206 -34 7 206 -33 minecraft:podzol
execute if score #zs room matches 23 run fill 8 201 -33 8 205 -32 minecraft:dirt
execute if score #zs room matches 23 run fill 8 206 -33 8 206 -32 minecraft:podzol
execute if score #zs room matches 23 run fill 14 201 -33 14 205 -32 minecraft:dirt
execute if score #zs room matches 23 run fill 14 206 -33 14 206 -32 minecraft:podzol
execute if score #zs room matches 23 run fill 13 201 -32 13 205 -31 minecraft:dirt
execute if score #zs room matches 23 run fill 13 206 -32 13 206 -31 minecraft:podzol
execute if score #zs room matches 23 run fill 9 201 -31 12 205 -31 minecraft:dirt
execute if score #zs room matches 23 run fill 9 206 -31 12 206 -31 minecraft:podzol
execute if score #zs room matches 23 run fill 10 201 -30 12 205 -29 minecraft:dirt
execute if score #zs room matches 24 run fill 10 206 -30 12 206 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -29 9 205 -29 minecraft:dirt
execute if score #zs room matches 24 run fill 8 206 -29 9 206 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 13 201 -29 13 205 -28 minecraft:dirt
execute if score #zs room matches 24 run fill 13 206 -29 13 206 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -28 12 205 -28 minecraft:dirt
execute if score #zs room matches 24 run fill 11 206 -28 12 206 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -27 11 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 11 206 -27 11 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -27 16 205 -27 minecraft:dirt
execute if score #zs room matches 24 run fill 14 206 -27 16 206 -27 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -26 16 205 -25 minecraft:dirt
execute if score #zs room matches 24 run fill 15 206 -26 16 206 -25 minecraft:podzol
execute if score #zs room matches 24 run fill 17 201 -25 17 205 -23 minecraft:dirt
execute if score #zs room matches 24 run fill 17 206 -25 17 206 -23 minecraft:podzol
execute if score #zs room matches 24 run fill 16 201 -24 16 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 16 206 -24 16 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -23 15 205 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 15 206 -23 15 206 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -51 7 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 5 207 -51 7 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -50 4 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 4 207 -50 4 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -50 8 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 8 207 -50 8 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 3 201 -49 3 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 3 207 -49 3 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 9 201 -49 9 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 9 207 -49 9 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 2 201 -48 2 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 2 207 -48 2 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 10 201 -48 10 206 -46 minecraft:dirt
execute if score #zs room matches 24 run fill 10 207 -48 10 207 -46 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -45 5 206 -45 minecraft:dirt
execute if score #zs room matches 24 run fill 5 207 -45 5 207 -45 minecraft:podzol
execute if score #zs room matches 24 run fill 8 201 -34 14 206 -34 minecraft:dirt
execute if score #zs room matches 24 run fill 8 207 -34 14 207 -34 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -33 13 206 -33 minecraft:dirt
execute if score #zs room matches 24 run fill 11 207 -33 13 207 -33 minecraft:podzol
execute if score #zs room matches 24 run fill 11 201 -32 12 206 -32 minecraft:dirt
execute if score #zs room matches 24 run fill 11 207 -32 12 207 -32 minecraft:podzol
execute if score #zs room matches 24 run fill 12 201 -27 13 206 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 12 207 -27 13 207 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -26 14 206 -22 minecraft:dirt
execute if score #zs room matches 24 run fill 14 207 -26 14 207 -22 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -24 15 206 -24 minecraft:dirt
execute if score #zs room matches 24 run fill 15 207 -24 15 207 -24 minecraft:podzol
execute if score #zs room matches 24 run fill 15 201 -28 15 211 -28 minecraft:andesite
execute if score #zs room matches 24 run fill 15 212 -28 15 212 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -29 15 211 -29 minecraft:stone
execute if score #zs room matches 24 run fill 14 212 -29 15 212 -29 minecraft:podzol
execute if score #zs room matches 24 run fill 14 201 -28 14 211 -28 minecraft:stone
execute if score #zs room matches 24 run fill 14 212 -28 14 212 -28 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -56 4 212 -55 minecraft:andesite
execute if score #zs room matches 24 run fill 4 213 -56 4 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 3 201 -55 3 212 -55 minecraft:andesite
execute if score #zs room matches 24 run fill 3 213 -55 3 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 5 201 -55 5 212 -55 minecraft:andesite
execute if score #zs room matches 24 run fill 5 213 -55 5 213 -55 minecraft:podzol
execute if score #zs room matches 24 run fill 9 201 -33 10 212 -32 minecraft:andesite
execute if score #zs room matches 24 run fill 9 213 -33 10 213 -32 minecraft:podzol
execute if score #zs room matches 24 run fill 4 201 -54 4 212 -54 minecraft:stone
execute if score #zs room matches 24 run fill 4 213 -54 4 213 -54 minecraft:podzol
execute if score #zs room matches 24 positioned 15 206 -59 run function rlk:room/prop/p_boulder
execute if score #zs room matches 24 positioned 12 206 -52 run function rlk:room/prop/p_hay
execute if score #zs room matches 24 positioned 11 207 -48 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 24 positioned 8 206 -22 run function rlk:room/prop/p_litter
execute if score #zs room matches 24 positioned 5 206 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 12 206 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 15 206 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 6 206 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 18 206 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 14 208 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 24 positioned 6 206 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 1 206 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 15 208 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 18 206 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 3 206 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 2 206 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 24 positioned 10 206 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 6 206 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 positioned 2 207 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 24 run setblock 4 214 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 24 run setblock 14 213 -29 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock 3 214 -55 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock 4 214 -56 minecraft:short_grass keep
execute if score #zs room matches 24 run setblock 5 214 -55 minecraft:short_grass keep
return 25
