# 구역 건설 (normal14_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 201 -40 -2 209 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 201 -21 -2 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -47 200 -25 -45 200 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -37 200 -30 -35 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 -6 -35 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -41 200 -39 -38 200 -38 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -34 -60 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -35 -60 210 -30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 203 -27 -60 206 -22 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -55 210 -40 -53 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 209 -40 -45 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -56 209 -40 -52 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -50 201 -40 -50 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -48 207 -40 -44 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -45 209 -40 -45 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 201 -21 -46 202 -21 minecraft:stone
execute if score #zs room matches 5 run fill -37 205 -40 -34 208 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -24 209 -40 -23 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 201 -40 -25 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -24 201 -40 -24 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -40 201 -17 -40 210 -17 minecraft:jungle_log
execute if score #zs room matches 6 run fill -40 202 -13 -40 203 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -40 201 -9 -40 210 -9 minecraft:jungle_log
execute if score #zs room matches 6 run fill -21 207 -9 -21 207 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -21 209 -7 -21 210 -6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -32 210 -1 -32 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -30 201 -1 -30 210 -1 minecraft:jungle_log
execute if score #zs room matches 6 run fill -30 210 -1 -27 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 201 -36 -1 201 -32 minecraft:stone
execute if score #zs room matches 6 run fill -1 210 -37 -1 210 -35 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 210 -29 -1 210 -24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 210 -34 -1 210 -32 minecraft:stone
execute if score #zs room matches 6 run fill -15 209 -40 -11 210 -40 minecraft:stone
execute if score #zs room matches 6 run fill -13 202 -40 -13 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -6 210 -40 -3 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -15 210 -21 -13 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -15 208 -21 -13 208 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -17 201 -21 -17 203 -21 minecraft:stone
execute if score #zs room matches 6 run fill -5 201 -21 -1 202 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -27 201 -39 -19 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -37 -26 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -37 -19 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -36 -42 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -36 -26 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -35 -45 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -35 -40 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -35 -24 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -35 -9 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -34 -7 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -33 -39 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -33 -21 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -32 -57 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -32 -47 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -32 -11 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -31 -56 201 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -31 -46 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -31 -16 201 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -31 -7 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -30 -55 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -30 -45 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -30 -40 201 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -29 -54 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -29 -42 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -29 -17 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -28 -16 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -26 -14 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -26 -8 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -25 -36 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -25 -13 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -25 -9 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -24 -50 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -24 -40 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -24 -34 201 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -24 -10 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -23 -42 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -22 -58 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -22 -43 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -22 -33 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -21 -32 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -17 -33 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -15 -34 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -13 -36 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -13 -27 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -34 -42 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -34 -42 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -33 -41 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -33 -41 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -32 -45 201 -31 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -32 -45 202 -31 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -32 -9 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -32 -9 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -31 -58 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -31 -58 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -31 -11 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -31 -11 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -31 -8 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -8 202 -31 -8 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -30 -56 201 -30 minecraft:dirt
execute if score #zs room matches 6 run fill -57 202 -30 -56 202 -30 minecraft:podzol
execute if score #zs room matches 6 run fill -56 201 -29 -56 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -56 202 -29 -56 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -29 -13 201 -29 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -29 -13 202 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -28 -55 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -55 202 -28 -55 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -28 -13 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -15 202 -28 -13 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -27 -11 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -12 202 -27 -11 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -26 -13 201 -26 minecraft:dirt
execute if score #zs room matches 6 run fill -13 202 -26 -13 202 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -25 -10 201 -25 minecraft:dirt
execute if score #zs room matches 6 run fill -10 202 -25 -10 202 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -24 -58 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -59 202 -24 -58 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -24 -37 201 -23 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -24 -37 202 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -23 -51 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 -23 -51 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -23 -40 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -23 -40 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -23 -35 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -23 -35 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -22 -42 201 -22 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -22 -42 202 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -22 -34 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -34 202 -22 -34 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -21 -35 201 -21 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -21 -35 202 -21 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -20 -33 201 -18 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -20 -33 202 -18 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -17 -35 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -17 -35 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -16 -36 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -16 -36 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -15 -37 201 -14 minecraft:dirt
execute if score #zs room matches 6 run fill -39 202 -15 -37 202 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -12 -28 201 -12 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -12 -28 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -12 -29 201 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -29 202 -12 -29 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -12 -27 201 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -27 202 -12 -27 202 -12 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -24 -51 201 -24 minecraft:stone
execute if score #zs room matches 6 run fill -51 202 -24 -51 202 -24 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -29 -57 202 -26 minecraft:dirt
execute if score #zs room matches 7 run fill -59 203 -29 -57 203 -26 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -25 -58 202 -25 minecraft:dirt
execute if score #zs room matches 7 run fill -59 203 -25 -58 203 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -39 201 -22 -37 202 -16 minecraft:dirt
execute if score #zs room matches 7 run fill -39 203 -22 -37 203 -16 minecraft:podzol
execute if score #zs room matches 7 run fill -40 201 -21 -40 202 -21 minecraft:dirt
execute if score #zs room matches 7 run fill -40 203 -21 -40 203 -21 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -21 -36 202 -17 minecraft:dirt
execute if score #zs room matches 7 run fill -36 203 -21 -36 203 -17 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -20 -35 202 -18 minecraft:dirt
execute if score #zs room matches 7 run fill -35 203 -20 -35 203 -18 minecraft:podzol
execute if score #zs room matches 7 run fill -28 201 -11 -28 202 -11 minecraft:dirt
execute if score #zs room matches 7 run fill -28 203 -11 -28 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 -24 -52 202 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -54 203 -24 -52 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -22 -55 202 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -57 203 -22 -55 203 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -11 -29 202 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -29 203 -11 -29 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -11 -27 202 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -27 203 -11 -27 203 -11 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -25 -52 202 -25 minecraft:stone
execute if score #zs room matches 7 run fill -57 203 -25 -52 203 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -24 -55 202 -23 minecraft:stone
execute if score #zs room matches 7 run fill -57 203 -24 -55 203 -23 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -10 -25 203 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -29 204 -10 -25 204 -7 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -6 -28 203 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -29 204 -6 -28 204 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -6 -25 203 -5 minecraft:stone
execute if score #zs room matches 7 run fill -27 204 -6 -25 204 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -17 201 -26 -16 206 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -17 207 -26 -16 207 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -37 -24 207 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -25 208 -37 -24 208 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -36 -24 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -24 208 -36 -24 208 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -46 201 -34 -46 207 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -46 208 -34 -46 208 -32 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -33 -47 207 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -47 208 -33 -47 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -33 -45 207 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -45 208 -33 -45 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -29 -11 207 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -12 208 -29 -11 208 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -15 -35 207 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -35 208 -15 -35 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -14 -36 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -36 208 -14 -36 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -14 -34 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -34 208 -14 -34 208 -14 minecraft:podzol
execute if score #zs room matches 7 run fill -25 201 -36 -25 207 -36 minecraft:stone
execute if score #zs room matches 7 run fill -25 208 -36 -25 208 -36 minecraft:podzol
execute if score #zs room matches 7 positioned -32 201 -12 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned -24 201 -12 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned -48 201 -30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned -37 201 -5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned -37 201 -35 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned -46 201 -28 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned -52 201 -39 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned -8 201 -39 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned -27 201 -18 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned -13 201 -22 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned -35 201 -6 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned -24 201 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -13 202 -32 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -29 205 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -17 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -40 202 -29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -45 201 -39 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -38 201 -33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -39 203 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -18 201 -33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -2 201 -29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -58 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -55 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -24 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -34 201 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -50 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -54 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -36 201 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -16 201 -38 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -24 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -23 201 -30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -43 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -23 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -24 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -52 201 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -42 203 -30 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -4 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -55 203 -26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -31 201 -32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -8 202 -34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -30 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -55 201 -38 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -24 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -50 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -8 202 -26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -2 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -34 202 -24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -24 201 -26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -32 202 -21 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -35 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -23 202 -38 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned -34 203 -21 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 run setblock -46 209 -33 minecraft:fern keep
execute if score #zs room matches 7 run setblock -45 209 -33 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -35 209 -15 minecraft:fern keep
execute if score #zs room matches 7 run setblock -35 209 -14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -34 209 -14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -25 209 -36 minecraft:fern keep
execute if score #zs room matches 7 run setblock -24 209 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -24 209 -36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -17 208 -25 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -16 208 -26 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -16 208 -25 minecraft:fern keep
execute if score #zs room matches 7 run setblock -11 209 -29 minecraft:fern keep
execute if score #zs room matches 7 run setblock -11 209 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned -33 201 -5 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned -25 201 -25 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 8 positioned -21 202 -37 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned -33 201 -5 run function rlk:room/prop/sf_moss
return 8
