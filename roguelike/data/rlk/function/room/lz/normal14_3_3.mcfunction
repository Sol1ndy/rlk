# 구역 건설 (normal14_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -26 32 200 -24 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 -38 2 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 31 200 -28 32 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill 31 200 -45 32 200 -44 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill 7 200 -28 10 200 -25 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 -28 29 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill 0 210 -58 0 210 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 203 -54 0 205 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 210 -55 0 210 -54 minecraft:andesite
execute if score #zs room matches 5 run fill 0 204 -59 0 205 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 203 -55 0 205 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 0 203 -45 0 204 -41 minecraft:andesite
execute if score #zs room matches 5 run fill 7 205 -60 8 208 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 9 208 -60 13 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 6 202 -60 9 202 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill 4 206 -60 5 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 206 -36 0 209 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 203 -29 0 203 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 209 -28 0 210 -27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 0 209 -40 0 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 4 201 -21 6 201 -21 minecraft:granite
execute if score #zs room matches 5 run fill 5 209 -21 8 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 9 208 -21 13 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 1 208 -21 2 210 -21 minecraft:granite
execute if score #zs room matches 5 run fill 39 204 -57 39 205 -57 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -49 39 209 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 204 -53 39 204 -48 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 39 210 -45 39 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 210 -54 39 210 -52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 208 -45 39 210 -44 minecraft:andesite
execute if score #zs room matches 5 run fill 29 201 -60 34 202 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 29 203 -60 30 203 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 35 201 -60 36 202 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -33 39 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 39 201 -36 39 201 -36 minecraft:andesite
execute if score #zs room matches 5 run fill 39 203 -29 39 204 -24 minecraft:andesite
execute if score #zs room matches 5 run fill 39 207 -33 39 208 -33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 21 209 -21 24 209 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 28 209 -21 32 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill 22 201 -21 24 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 9 201 -59 10 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -59 19 201 -58 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -59 25 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -59 32 201 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 8 201 -58 8 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -58 20 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 -57 9 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -57 19 201 -52 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -55 29 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -55 31 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 35 201 -55 35 201 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -54 10 201 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -54 18 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -54 28 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -54 34 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -54 38 201 -54 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -53 33 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -52 17 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -50 16 201 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 19 201 -50 19 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 32 201 -50 32 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -48 37 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -47 38 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -36 15 201 -34 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -35 25 201 -35 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -34 25 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -33 14 201 -33 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -32 13 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -32 25 201 -31 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -31 14 201 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -31 20 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -30 24 201 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -29 16 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -29 19 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -28 17 201 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -28 23 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -27 24 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -26 17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 25 201 -26 25 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -50 15 201 -50 minecraft:andesite
execute if score #zs room matches 5 run fill 15 202 -50 15 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -59 17 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -59 17 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 26 201 -59 30 201 -56 minecraft:dirt
execute if score #zs room matches 5 run fill 26 202 -59 30 202 -56 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -57 10 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -57 10 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -57 18 201 -55 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -57 18 202 -55 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -55 11 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 11 202 -55 11 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -55 17 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -55 17 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -53 13 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill 12 202 -53 13 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill 37 201 -53 38 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 37 202 -53 38 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -52 15 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 -52 15 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 34 201 -51 35 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 34 202 -51 35 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 33 201 -50 33 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 33 202 -50 33 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -49 20 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -49 20 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 38 201 -48 38 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill 38 202 -48 38 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -34 19 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 16 202 -34 19 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -33 15 201 -30 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 -33 15 202 -30 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -32 14 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -32 14 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -32 20 201 -32 minecraft:dirt
execute if score #zs room matches 5 run fill 20 202 -32 20 202 -32 minecraft:podzol
execute if score #zs room matches 5 run fill 17 201 -29 17 201 -29 minecraft:dirt
execute if score #zs room matches 5 run fill 17 202 -29 17 202 -29 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -50 20 201 -50 minecraft:stone
execute if score #zs room matches 5 run fill 20 202 -50 20 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 20 201 -48 20 201 -48 minecraft:stone
execute if score #zs room matches 5 run fill 20 202 -48 20 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -52 14 202 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 12 203 -52 14 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 24 201 -50 26 202 -49 minecraft:andesite
execute if score #zs room matches 5 run fill 24 203 -50 26 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 21 201 -48 23 202 -48 minecraft:andesite
execute if score #zs room matches 5 run fill 21 203 -48 23 203 -48 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -52 11 202 -49 minecraft:stone
execute if score #zs room matches 5 run fill 10 203 -52 11 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -51 27 202 -51 minecraft:stone
execute if score #zs room matches 6 run fill 21 203 -51 27 203 -51 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -50 14 202 -49 minecraft:stone
execute if score #zs room matches 6 run fill 12 203 -50 14 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -50 23 202 -49 minecraft:stone
execute if score #zs room matches 6 run fill 21 203 -50 23 203 -49 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -50 27 202 -48 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 -50 27 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -48 26 202 -48 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 -48 26 203 -48 minecraft:podzol
execute if score #zs room matches 6 run fill 29 201 -54 29 206 -54 minecraft:andesite
execute if score #zs room matches 6 run fill 29 207 -54 29 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -45 9 206 -45 minecraft:andesite
execute if score #zs room matches 6 run fill 8 207 -45 9 207 -45 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 29 206 -22 minecraft:andesite
execute if score #zs room matches 6 run fill 27 207 -24 29 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 30 201 -55 30 206 -53 minecraft:stone
execute if score #zs room matches 6 run fill 30 207 -55 30 207 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -54 31 206 -54 minecraft:stone
execute if score #zs room matches 6 run fill 31 207 -54 31 207 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -44 9 206 -44 minecraft:stone
execute if score #zs room matches 6 run fill 8 207 -44 9 207 -44 minecraft:podzol
execute if score #zs room matches 6 run fill 25 201 -24 26 206 -22 minecraft:stone
execute if score #zs room matches 6 run fill 25 207 -24 26 207 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -57 38 207 -57 minecraft:andesite
execute if score #zs room matches 6 run fill 36 208 -57 38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -54 13 207 -54 minecraft:andesite
execute if score #zs room matches 6 run fill 12 208 -54 13 208 -54 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -24 23 207 -23 minecraft:andesite
execute if score #zs room matches 6 run fill 21 208 -24 23 208 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -56 38 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill 36 208 -56 38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -55 13 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill 12 208 -55 13 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -54 36 207 -53 minecraft:stone
execute if score #zs room matches 6 run fill 35 208 -54 36 208 -53 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -53 34 207 -52 minecraft:stone
execute if score #zs room matches 6 run fill 34 208 -53 34 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -52 35 207 -52 minecraft:stone
execute if score #zs room matches 6 run fill 35 208 -52 35 208 -52 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -36 28 207 -35 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -36 28 208 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -29 14 207 -28 minecraft:stone
execute if score #zs room matches 6 run fill 13 208 -29 14 208 -28 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -24 20 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 19 208 -24 20 208 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -24 24 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 24 208 -24 24 208 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -22 23 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 21 208 -22 23 208 -22 minecraft:podzol
execute if score #zs room matches 6 positioned 20 202 -33 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 29 201 -44 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 19 202 -48 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 5 201 -56 run function rlk:room/prop/p_boulder
execute if score #zs room matches 6 positioned 36 201 -41 run function rlk:room/prop/p_lantern
execute if score #zs room matches 6 positioned 5 201 -42 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 37 201 -28 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 6 positioned 32 201 -45 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 6 positioned 9 201 -50 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 6 positioned 34 201 -39 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 6 positioned 26 201 -31 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 1 201 -47 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 6 positioned 35 201 -34 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 1 201 -53 run function rlk:room/prop/p_hay
execute if score #zs room matches 6 positioned 7 201 -38 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 6 positioned 2 201 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 17 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 13 203 -58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 28 203 -57 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 17 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 4 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 34 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 4 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 4 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 38 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 37 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 23 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 35 201 -26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 13 204 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 8 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 35 201 -41 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 29 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 11 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 25 201 -36 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 20 202 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 2 201 -56 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 36 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 8 201 -50 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 1 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 25 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 3 201 -41 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 20 203 -50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 30 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 6 positioned 21 201 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 positioned 25 204 -48 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 6 positioned 23 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 18 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 6 run setblock 8 208 -44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 9 208 -45 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 9 208 -44 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 12 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 13 209 -55 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 13 209 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 14 209 -29 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 19 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 19 209 -22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 20 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 20 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 21 209 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 22 209 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 23 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 24 209 -23 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 25 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 25 208 -22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 208 -24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 26 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 209 -36 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 27 209 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 208 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 28 209 -35 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 28 208 -24 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 28 208 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 29 208 -23 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 29 208 -22 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 30 208 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -53 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 31 208 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 35 209 -54 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 35 209 -53 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 35 209 -52 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 36 209 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 36 209 -56 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 36 209 -55 minecraft:short_grass keep
execute if score #zs room matches 6 run setblock 37 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 38 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 positioned 7 201 -30 run function rlk:room/prop/p_oak
execute if score #zs room matches 7 positioned 32 201 -40 run function rlk:room/prop/p_oak_big
return 7
