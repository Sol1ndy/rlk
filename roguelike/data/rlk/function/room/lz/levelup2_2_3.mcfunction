# 구역 건설 (levelup2_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 23 200 -28 27 200 -26 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 200 -34 23 200 -31 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 49 200 -18 51 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 29 200 -10 33 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 9 200 -37 13 200 -34 minecraft:moss_block
execute if score #zs room matches 5 run fill 21 200 -33 24 200 -31 minecraft:gravel
execute if score #zs room matches 5 run fill 5 200 -25 9 200 -23 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 4 200 -25 7 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 18 200 -23 22 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 207 -27 0 209 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 0 207 -30 0 210 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 0 205 -40 0 208 -36 minecraft:granite
execute if score #zs room matches 5 run fill 0 204 -36 0 206 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 203 -30 0 205 -28 minecraft:andesite
execute if score #zs room matches 5 run fill 0 207 -40 5 210 -40 minecraft:tuff
execute if score #zs room matches 6 run fill 15 203 -40 18 203 -40 minecraft:andesite
execute if score #zs room matches 6 run fill 15 202 -40 16 204 -40 minecraft:granite
execute if score #zs room matches 6 run fill 4 210 -40 5 210 -40 minecraft:andesite
execute if score #zs room matches 6 run fill 11 210 -40 14 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 8 209 -21 13 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 14 210 -21 17 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 4 202 -21 9 202 -21 minecraft:granite
execute if score #zs room matches 6 run fill 10 210 -21 15 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 15 210 -21 17 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 17 209 -21 17 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 204 -26 39 207 -26 minecraft:andesite
execute if score #zs room matches 6 run fill 39 205 -28 39 205 -25 minecraft:moss_block
execute if score #zs room matches 6 run fill 39 205 -27 39 206 -23 minecraft:andesite
execute if score #zs room matches 6 run fill 39 210 -33 39 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 209 -36 39 210 -34 minecraft:moss_block
execute if score #zs room matches 6 run fill 39 206 -22 39 208 -22 minecraft:andesite
execute if score #zs room matches 6 run fill 26 208 -40 30 210 -40 minecraft:andesite
execute if score #zs room matches 6 run fill 23 205 -40 24 205 -40 minecraft:cobblestone
execute if score #zs room matches 6 run fill 21 205 -40 25 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 26 206 -40 31 208 -40 minecraft:andesite
execute if score #zs room matches 6 run fill 20 209 -19 20 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 20 206 -19 20 209 -16 minecraft:moss_block
execute if score #zs room matches 6 run fill 20 203 -4 20 206 -4 minecraft:moss_block
execute if score #zs room matches 6 run fill 30 207 -1 31 209 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 26 206 -1 26 207 -1 minecraft:moss_block
execute if score #zs room matches 6 run fill 31 209 -1 33 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 22 204 -1 27 207 -1 minecraft:cobblestone
execute if score #zs room matches 6 run fill 59 209 -19 59 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 59 209 -13 59 209 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 59 205 -10 59 207 -5 minecraft:granite
execute if score #zs room matches 6 run fill 48 208 -20 49 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 49 206 -20 49 207 -20 minecraft:cobblestone
execute if score #zs room matches 6 run fill 56 205 -20 59 207 -20 minecraft:andesite
execute if score #zs room matches 6 run fill 40 209 -20 45 209 -20 minecraft:tuff
execute if score #zs room matches 6 run fill 48 202 -20 49 203 -20 minecraft:andesite
execute if score #zs room matches 6 run fill 42 209 -1 47 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 49 203 -1 52 204 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 48 209 -1 52 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 54 210 -1 55 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill 44 208 -1 45 210 -1 minecraft:andesite
execute if score #zs room matches 6 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 32 201 -39 32 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill 31 201 -37 31 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -36 32 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -35 34 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -34 35 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -33 38 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -32 36 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -27 6 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -26 36 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -25 34 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -24 3 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill 27 201 -24 27 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 37 201 -24 37 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -23 3 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill 24 201 -22 26 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -21 23 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -20 22 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 21 201 -19 21 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 57 201 -19 57 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -18 58 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -17 54 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -16 31 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -16 53 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 51 201 -15 52 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -14 30 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -13 29 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 52 201 -12 53 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill 54 201 -11 54 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 58 201 -11 58 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 53 201 -10 53 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill 55 201 -10 57 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -9 40 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -9 46 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -8 37 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -8 42 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -7 43 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -5 34 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 43 201 -4 43 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 44 201 -3 44 201 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 41 201 -14 41 201 -14 minecraft:andesite
execute if score #zs room matches 6 run fill 41 202 -14 41 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -39 34 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -39 34 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -39 38 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -39 38 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -38 33 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -38 33 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -37 32 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill 32 202 -37 32 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -36 34 201 -36 minecraft:dirt
execute if score #zs room matches 6 run fill 34 202 -36 34 202 -36 minecraft:podzol
execute if score #zs room matches 6 run fill 35 201 -35 35 201 -35 minecraft:dirt
execute if score #zs room matches 6 run fill 35 202 -35 35 202 -35 minecraft:podzol
execute if score #zs room matches 6 run fill 38 201 -35 38 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 38 202 -35 38 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -34 37 201 -34 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -34 37 202 -34 minecraft:podzol
execute if score #zs room matches 6 run fill 36 201 -33 36 201 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 36 202 -33 36 202 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -23 2 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill 1 202 -23 2 202 -22 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 -17 57 201 -11 minecraft:dirt
execute if score #zs room matches 7 run fill 55 202 -17 57 202 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -16 54 201 -12 minecraft:dirt
execute if score #zs room matches 7 run fill 54 202 -16 54 202 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 58 201 -16 58 201 -12 minecraft:dirt
execute if score #zs room matches 7 run fill 58 202 -16 58 202 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -15 53 201 -13 minecraft:dirt
execute if score #zs room matches 7 run fill 53 202 -15 53 202 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 -13 41 201 -13 minecraft:dirt
execute if score #zs room matches 7 run fill 41 202 -13 41 202 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -10 45 201 -10 minecraft:dirt
execute if score #zs room matches 7 run fill 45 202 -10 45 202 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 -12 41 201 -12 minecraft:stone
execute if score #zs room matches 7 run fill 41 202 -12 41 202 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -10 44 201 -10 minecraft:stone
execute if score #zs room matches 7 run fill 44 202 -10 44 202 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 46 201 -10 46 201 -10 minecraft:stone
execute if score #zs room matches 7 run fill 46 202 -10 46 202 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -15 47 202 -13 minecraft:andesite
execute if score #zs room matches 7 run fill 45 203 -15 47 203 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 40 201 -14 40 202 -14 minecraft:andesite
execute if score #zs room matches 7 run fill 40 203 -14 40 203 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -12 44 202 -11 minecraft:andesite
execute if score #zs room matches 7 run fill 42 203 -12 44 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 35 201 -39 37 202 -36 minecraft:dirt
execute if score #zs room matches 7 run fill 35 203 -39 37 203 -36 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -38 34 202 -37 minecraft:dirt
execute if score #zs room matches 7 run fill 34 203 -38 34 203 -37 minecraft:podzol
execute if score #zs room matches 7 run fill 38 201 -38 38 202 -36 minecraft:dirt
execute if score #zs room matches 7 run fill 38 203 -38 38 203 -36 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -35 37 202 -35 minecraft:dirt
execute if score #zs room matches 7 run fill 36 203 -35 37 203 -35 minecraft:podzol
execute if score #zs room matches 7 run fill 40 201 -13 40 202 -13 minecraft:dirt
execute if score #zs room matches 7 run fill 40 203 -13 40 203 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 42 201 -15 44 202 -13 minecraft:stone
execute if score #zs room matches 7 run fill 42 203 -15 44 203 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 48 201 -15 48 202 -11 minecraft:stone
execute if score #zs room matches 7 run fill 48 203 -15 48 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 40 201 -12 40 202 -12 minecraft:stone
execute if score #zs room matches 7 run fill 40 203 -12 40 203 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -12 47 202 -11 minecraft:stone
execute if score #zs room matches 7 run fill 45 203 -12 47 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -14 39 203 -13 minecraft:andesite
execute if score #zs room matches 7 run fill 39 204 -14 39 204 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -12 38 203 -12 minecraft:andesite
execute if score #zs room matches 7 run fill 34 204 -12 38 204 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -15 39 203 -15 minecraft:stone
execute if score #zs room matches 7 run fill 34 204 -15 39 204 -15 minecraft:podzol
execute if score #zs room matches 7 run fill 34 201 -14 38 203 -13 minecraft:stone
execute if score #zs room matches 7 run fill 34 204 -14 38 204 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 39 201 -12 39 203 -12 minecraft:stone
execute if score #zs room matches 7 run fill 39 204 -12 39 204 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -28 16 206 -28 minecraft:andesite
execute if score #zs room matches 7 run fill 15 207 -28 16 207 -28 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -6 52 206 -5 minecraft:andesite
execute if score #zs room matches 7 run fill 52 207 -6 52 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 51 201 -5 51 206 -5 minecraft:andesite
execute if score #zs room matches 7 run fill 51 207 -5 51 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 -5 53 206 -5 minecraft:andesite
execute if score #zs room matches 7 run fill 53 207 -5 53 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -29 16 206 -29 minecraft:stone
execute if score #zs room matches 7 run fill 15 207 -29 16 207 -29 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -4 52 206 -4 minecraft:stone
execute if score #zs room matches 7 run fill 52 207 -4 52 207 -4 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -19 53 207 -19 minecraft:andesite
execute if score #zs room matches 7 run fill 52 208 -19 53 208 -19 minecraft:podzol
execute if score #zs room matches 7 run fill 23 201 -11 24 207 -10 minecraft:andesite
execute if score #zs room matches 7 run fill 23 208 -11 24 208 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 45 201 -5 45 207 -5 minecraft:andesite
execute if score #zs room matches 7 run fill 45 208 -5 45 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -4 44 207 -4 minecraft:andesite
execute if score #zs room matches 7 run fill 44 208 -4 44 208 -4 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 -19 56 207 -18 minecraft:stone
execute if score #zs room matches 7 run fill 54 208 -19 56 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill 52 201 -18 53 207 -18 minecraft:stone
execute if score #zs room matches 7 run fill 52 208 -18 53 208 -18 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 -6 44 207 -5 minecraft:stone
execute if score #zs room matches 7 run fill 44 208 -6 44 208 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 43 201 -5 43 207 -5 minecraft:stone
execute if score #zs room matches 7 run fill 43 208 -5 43 208 -5 minecraft:podzol
execute if score #zs room matches 7 positioned 18 201 -33 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 31 201 -8 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned 37 202 -8 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned 38 203 -35 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 29 201 -2 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 30 202 -20 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 24 201 -7 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned 13 201 -37 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned 55 202 -10 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 7 positioned 14 201 -34 run function rlk:room/prop/p_hay
execute if score #zs room matches 7 positioned 12 201 -30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 35 204 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 6 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 16 201 -31 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 33 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 34 202 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 33 201 -28 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 16 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 31 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 34 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 31 201 -2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 7 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 4 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 37 202 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 46 204 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 37 202 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 9 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 21 201 -22 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 36 202 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned 4 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 51 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned 49 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 43 201 -9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned 51 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock 15 208 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 15 208 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 23 209 -10 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 24 209 -10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 44 209 -6 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 44 209 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 45 209 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 51 208 -5 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 208 -6 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 52 208 -5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 52 208 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 53 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 54 209 -19 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 54 209 -18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 56 209 -18 minecraft:short_grass keep
execute if score #zs room matches 8 positioned 10 201 -30 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 32 202 -23 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 11 201 -32 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 24 201 -35 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 8 positioned 24 202 -17 run function rlk:room/prop/p_birch
execute if score #zs room matches 8 positioned 35 202 -21 run function rlk:room/prop/p_oak
execute if score #zs room matches 8 positioned 26 202 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 7 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 8 positioned 6 201 -31 run function rlk:room/prop/p_grass
return 8
