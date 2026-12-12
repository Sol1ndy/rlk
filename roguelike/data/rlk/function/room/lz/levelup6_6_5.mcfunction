# 구역 건설 (levelup6_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 210 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -60 -41 210 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -59 -41 209 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 210 -59 -41 210 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -40 -60 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -21 -41 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -40 -41 209 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -40 -41 210 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -60 -21 210 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 -60 -22 210 -60 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 -59 -22 209 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 210 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 -21 -22 210 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -40 -22 209 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -28 201 -24 -26 201 -23 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 201 -50 -22 201 -48 minecraft:moss_block
execute if score #zs room matches 5 run fill -27 201 -53 -23 201 -50 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -32 201 -26 -28 201 -25 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -55 201 -59 -54 201 -57 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -39 201 -55 -38 201 -52 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -58 201 -43 -56 201 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 210 -54 -60 211 -54 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 202 -47 -60 203 -43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 211 -49 -60 211 -48 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -55 -60 211 -52 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -58 206 -60 -55 207 -60 minecraft:stone
execute if score #zs room matches 5 run fill -44 209 -60 -43 211 -60 minecraft:stone
execute if score #zs room matches 5 run fill -55 206 -60 -55 206 -60 minecraft:stone
execute if score #zs room matches 5 run fill -56 211 -60 -51 211 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -54 201 -60 -54 201 -60 minecraft:stone
execute if score #zs room matches 5 run fill -60 201 -39 -60 203 -37 minecraft:stone
execute if score #zs room matches 5 run fill -60 201 -35 -60 211 -35 minecraft:jungle_log
execute if score #zs room matches 5 run fill -60 210 -26 -60 211 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 211 -29 -60 211 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 -24 -60 207 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 211 -27 -60 211 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -51 201 -21 -51 211 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill -57 201 -21 -57 211 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill -49 201 -21 -46 203 -21 minecraft:stone
execute if score #zs room matches 5 run fill -53 210 -21 -52 211 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 201 -45 -21 211 -45 minecraft:jungle_log
execute if score #zs room matches 5 run fill -21 206 -48 -21 208 -47 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 210 -60 -21 211 -58 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 211 -48 -21 211 -46 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -43 -21 211 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 211 -60 -21 211 -58 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -23 210 -60 -21 211 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -37 201 -60 -33 201 -60 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -22 210 -60 -22 211 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -36 -21 211 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 -25 -21 211 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 207 -32 -21 208 -27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 204 -29 -21 204 -27 minecraft:stone
execute if score #zs room matches 5 run fill -21 206 -34 -21 207 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 208 -29 -21 210 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -29 211 -21 -24 211 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 210 -21 -36 211 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -26 201 -21 -26 211 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill -34 204 -21 -33 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 211 -21 -40 211 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -31 201 -21 -31 211 -21 minecraft:jungle_log
execute if score #zs room matches 5 run fill -60 211 -60 -60 211 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 211 -60 -41 211 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 211 -59 -41 211 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 211 -40 -60 211 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 211 -21 -41 211 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 211 -40 -41 211 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 211 -60 -21 211 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 211 -60 -22 211 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 211 -59 -22 211 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 211 -40 -21 211 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 211 -21 -22 211 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 211 -40 -22 211 -22 minecraft:air
execute if score #zs room matches 6 run fill -58 201 -59 -22 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -52 -50 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -52 -22 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -51 -52 201 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -51 -22 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -50 -30 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -50 -22 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -49 -59 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -49 -37 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -49 -35 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -49 -30 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -48 -38 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -48 -28 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -47 -30 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -45 -39 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -44 -41 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -44 -36 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -44 -25 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -44 -22 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -43 -22 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -40 -50 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -49 201 -39 -45 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -39 -35 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -38 -52 201 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -37 -50 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -36 -22 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -35 -54 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -35 -34 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -34 -25 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -31 201 -33 -27 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -32 -58 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -32 -45 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -32 -32 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -31 -33 201 -22 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 -29 -52 201 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -26 -45 201 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -26 -22 201 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -59 -59 201 -50 minecraft:dirt
execute if score #zs room matches 7 run fill -59 202 -59 -59 202 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -52 -45 201 -51 minecraft:dirt
execute if score #zs room matches 7 run fill -49 202 -52 -45 202 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -51 -50 201 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -51 202 -51 -50 202 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -44 201 -51 -43 201 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -44 202 -51 -43 202 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -50 -49 201 -50 minecraft:dirt
execute if score #zs room matches 7 run fill -49 202 -50 -49 202 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -50 -45 201 -50 minecraft:dirt
execute if score #zs room matches 7 run fill -45 202 -50 -45 202 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -42 201 -50 -42 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -42 202 -50 -42 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -49 -32 201 -48 minecraft:dirt
execute if score #zs room matches 7 run fill -34 202 -49 -32 202 -48 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -48 -51 201 -41 minecraft:dirt
execute if score #zs room matches 7 run fill -51 202 -48 -51 202 -41 minecraft:podzol
execute if score #zs room matches 7 run fill -43 201 -48 -43 201 -48 minecraft:dirt
execute if score #zs room matches 7 run fill -43 202 -48 -43 202 -48 minecraft:podzol
execute if score #zs room matches 7 run fill -41 201 -48 -41 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -41 202 -48 -41 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -31 201 -48 -30 201 -48 minecraft:dirt
execute if score #zs room matches 7 run fill -31 202 -48 -30 202 -48 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 -47 -37 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -37 202 -47 -37 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -35 201 -47 -33 201 -40 minecraft:dirt
execute if score #zs room matches 7 run fill -35 202 -47 -33 202 -40 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -46 -36 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -36 202 -46 -36 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -45 -59 201 -39 minecraft:dirt
execute if score #zs room matches 7 run fill -59 202 -45 -59 202 -39 minecraft:podzol
execute if score #zs room matches 7 run fill -44 201 -45 -43 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -44 202 -45 -43 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -45 -38 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -38 202 -45 -38 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -44 -45 201 -40 minecraft:dirt
execute if score #zs room matches 7 run fill -45 202 -44 -45 202 -40 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -44 -24 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -24 202 -44 -24 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -43 -50 201 -41 minecraft:dirt
execute if score #zs room matches 7 run fill -50 202 -43 -50 202 -41 minecraft:podzol
execute if score #zs room matches 7 run fill -23 201 -43 -23 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -23 202 -43 -23 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -42 -49 201 -40 minecraft:dirt
execute if score #zs room matches 7 run fill -49 202 -42 -49 202 -40 minecraft:podzol
execute if score #zs room matches 7 run fill -22 201 -42 -22 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -22 202 -42 -22 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -41 -46 201 -40 minecraft:dirt
execute if score #zs room matches 7 run fill -48 202 -41 -46 202 -40 minecraft:podzol
execute if score #zs room matches 7 run fill -32 201 -40 -25 201 -39 minecraft:dirt
execute if score #zs room matches 7 run fill -32 202 -40 -25 202 -39 minecraft:podzol
execute if score #zs room matches 7 run fill -34 201 -39 -33 201 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -34 202 -39 -33 202 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -58 201 -38 -53 201 -38 minecraft:dirt
execute if score #zs room matches 7 run fill -58 202 -38 -53 202 -38 minecraft:podzol
execute if score #zs room matches 7 run fill -32 201 -38 -30 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -32 202 -38 -30 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -38 -25 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -27 202 -38 -25 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -55 201 -37 -51 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -55 202 -37 -51 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -56 201 -36 -54 201 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -56 202 -36 -54 202 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -36 -27 201 -34 minecraft:dirt
execute if score #zs room matches 7 run fill -29 202 -36 -27 202 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -58 201 -35 -55 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -58 202 -35 -55 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -33 201 -35 -33 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -33 202 -35 -33 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -34 -58 201 -33 minecraft:dirt
execute if score #zs room matches 7 run fill -59 202 -34 -58 202 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -31 201 -34 -30 201 -34 minecraft:dirt
execute if score #zs room matches 7 run fill -31 202 -34 -30 202 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -24 201 -34 -22 201 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -24 202 -34 -22 202 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -32 -48 201 -32 minecraft:dirt
execute if score #zs room matches 7 run fill -50 202 -32 -48 202 -32 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -31 -50 201 -31 minecraft:dirt
execute if score #zs room matches 7 run fill -50 202 -31 -50 202 -31 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -31 -48 201 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -48 202 -31 -48 202 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -29 -51 201 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -51 202 -29 -51 202 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -27 -49 201 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -50 202 -27 -49 202 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -27 -45 201 -27 minecraft:dirt
execute if score #zs room matches 7 run fill -47 202 -27 -45 202 -27 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -50 -46 202 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -48 203 -50 -46 203 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -49 -49 202 -43 minecraft:dirt
execute if score #zs room matches 7 run fill -49 203 -49 -49 203 -43 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -49 -45 202 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -45 203 -49 -45 203 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -48 -50 202 -44 minecraft:dirt
execute if score #zs room matches 7 run fill -50 203 -48 -50 203 -44 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -48 -47 202 -48 minecraft:dirt
execute if score #zs room matches 7 run fill -48 203 -48 -47 203 -48 minecraft:podzol
execute if score #zs room matches 7 run fill -44 201 -48 -44 202 -46 minecraft:dirt
execute if score #zs room matches 7 run fill -44 203 -48 -44 203 -46 minecraft:podzol
execute if score #zs room matches 7 run fill -48 201 -47 -48 202 -42 minecraft:dirt
execute if score #zs room matches 7 run fill -48 203 -47 -48 203 -42 minecraft:podzol
execute if score #zs room matches 7 run fill -43 201 -47 -43 202 -46 minecraft:dirt
execute if score #zs room matches 7 run fill -43 203 -47 -43 203 -46 minecraft:podzol
execute if score #zs room matches 7 run fill -45 201 -46 -45 202 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -45 203 -46 -45 203 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -47 201 -45 -46 202 -42 minecraft:dirt
execute if score #zs room matches 7 run fill -47 203 -45 -46 203 -42 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -38 -59 202 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -59 203 -38 -59 203 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -58 201 -37 -56 202 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -58 203 -37 -56 203 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -58 201 -36 -57 202 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -58 203 -36 -57 203 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -53 201 -36 -52 202 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -53 203 -36 -52 203 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -49 201 -31 -49 202 -28 minecraft:dirt
execute if score #zs room matches 7 run fill -49 203 -31 -49 203 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -50 201 -30 -50 202 -28 minecraft:dirt
execute if score #zs room matches 7 run fill -50 203 -30 -50 203 -28 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -36 -51 202 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -51 203 -36 -51 203 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -52 201 -35 -52 203 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -52 204 -35 -52 204 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -53 201 -35 -53 203 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -53 204 -35 -53 204 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -51 201 -35 -51 203 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -51 204 -35 -51 204 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -57 201 -34 -51 204 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -57 205 -34 -51 205 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -54 201 -32 -52 204 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -54 205 -32 -52 205 -30 minecraft:podzol
execute if score #zs room matches 8 run fill -57 201 -32 -55 204 -30 minecraft:stone
execute if score #zs room matches 8 run fill -57 205 -32 -55 205 -30 minecraft:podzol
execute if score #zs room matches 8 run fill -51 201 -32 -51 204 -30 minecraft:stone
execute if score #zs room matches 8 run fill -51 205 -32 -51 205 -30 minecraft:podzol
execute if score #zs room matches 8 run fill -37 201 -48 -37 207 -48 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -37 208 -48 -37 208 -48 minecraft:podzol
execute if score #zs room matches 8 run fill -29 201 -50 -28 207 -49 minecraft:stone
execute if score #zs room matches 8 run fill -29 208 -50 -28 208 -49 minecraft:podzol
execute if score #zs room matches 8 run fill -36 201 -49 -36 207 -47 minecraft:stone
execute if score #zs room matches 8 run fill -36 208 -49 -36 208 -47 minecraft:podzol
execute if score #zs room matches 8 run fill -35 201 -48 -35 207 -48 minecraft:stone
execute if score #zs room matches 8 run fill -35 208 -48 -35 208 -48 minecraft:podzol
execute if score #zs room matches 8 run fill -46 201 -48 -45 208 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -46 209 -48 -45 209 -47 minecraft:podzol
execute if score #zs room matches 8 run fill -47 201 -47 -47 208 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -47 209 -47 -47 209 -46 minecraft:podzol
execute if score #zs room matches 8 run fill -46 201 -46 -46 208 -46 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -46 209 -46 -46 209 -46 minecraft:podzol
execute if score #zs room matches 8 run fill -29 201 -38 -28 208 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -29 209 -38 -28 209 -37 minecraft:podzol
execute if score #zs room matches 8 run fill -33 201 -34 -32 208 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -33 209 -34 -32 209 -33 minecraft:podzol
execute if score #zs room matches 8 run fill -34 201 -33 -34 208 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -34 209 -33 -34 209 -32 minecraft:podzol
execute if score #zs room matches 8 run fill -33 201 -32 -33 208 -32 minecraft:stone
execute if score #zs room matches 8 run fill -33 209 -32 -33 209 -32 minecraft:podzol
execute if score #zs room matches 8 run fill -57 186 -60 -53 199 -54 minecraft:stone
execute if score #zs room matches 8 run fill -41 186 -60 -35 199 -53 minecraft:stone
execute if score #zs room matches 9 run fill -33 186 -57 -29 199 -53 minecraft:stone
execute if score #zs room matches 9 run fill -27 186 -57 -21 199 -53 minecraft:stone
execute if score #zs room matches 10 run fill -57 186 -52 -53 199 -49 minecraft:stone
execute if score #zs room matches 10 run fill -57 186 -47 -53 199 -40 minecraft:stone
execute if score #zs room matches 11 run fill -56 186 -59 -54 186 -55 minecraft:dirt
execute if score #zs room matches 11 run fill -56 187 -59 -54 188 -55 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill -56 189 -59 -54 202 -55 minecraft:air
execute if score #zs room matches 11 run fill -40 186 -59 -36 186 -54 minecraft:dirt
execute if score #zs room matches 11 run fill -40 187 -59 -36 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill -40 189 -59 -36 202 -54 minecraft:air
execute if score #zs room matches 11 run fill -32 186 -56 -30 186 -54 minecraft:dirt
execute if score #zs room matches 11 run fill -32 187 -56 -30 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill -32 189 -56 -30 202 -54 minecraft:air
execute if score #zs room matches 11 run fill -26 186 -56 -22 186 -54 minecraft:dirt
execute if score #zs room matches 11 run fill -26 187 -56 -22 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 11 run fill -26 189 -56 -22 202 -54 minecraft:air
execute if score #zs room matches 12 run fill -56 186 -51 -54 186 -50 minecraft:dirt
execute if score #zs room matches 12 run fill -56 187 -51 -54 188 -50 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 12 run fill -56 189 -51 -54 202 -50 minecraft:air
execute if score #zs room matches 12 run fill -56 186 -46 -54 186 -41 minecraft:dirt
execute if score #zs room matches 12 run fill -56 187 -46 -54 188 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 12 run fill -56 189 -46 -54 202 -41 minecraft:air
execute if score #zs room matches 12 positioned -27 202 -57 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -43 202 -33 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 12 positioned -46 202 -56 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned -42 202 -29 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 12 positioned -51 202 -55 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned -29 202 -27 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned -47 202 -36 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 12 positioned -33 202 -26 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -53 202 -51 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 12 positioned -39 202 -49 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned -28 202 -43 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -24 202 -26 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 12 positioned -28 202 -32 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned -25 203 -39 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -47 202 -59 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -34 203 -44 run function rlk:room/prop/sf_bush
execute if score #zs room matches 12 positioned -50 202 -33 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 12 positioned -47 203 -51 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned -34 203 -39 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 12 positioned -59 202 -29 run function rlk:room/prop/sf_rock
execute if score #zs room matches 12 positioned -33 202 -59 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 12 positioned -27 202 -47 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 12 positioned -27 202 -53 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned -37 202 -33 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 12 positioned -30 202 -52 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -24 202 -45 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -35 203 -42 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -51 205 -35 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned -46 202 -57 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -27 202 -33 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -36 202 -54 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -27 202 -51 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -26 202 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -26 202 -46 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -31 202 -53 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -51 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -51 202 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -30 202 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -47 202 -25 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -36 202 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -57 202 -25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -44 203 -49 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -49 202 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -34 202 -58 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -26 202 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -43 202 -30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -32 202 -43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -33 203 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -45 202 -57 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -45 204 -49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -58 202 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -41 202 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -22 202 -52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -36 202 -41 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -54 202 -56 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 positioned -28 202 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -42 203 -46 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned -32 202 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned -35 203 -41 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned -30 202 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -57 202 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -31 202 -53 run function rlk:room/prop/sf_moss
execute if score #zs room matches 12 positioned -32 202 -43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -25 202 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -37 202 -41 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -37 202 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -39 202 -59 run function rlk:room/prop/sf_fern
execute if score #zs room matches 12 positioned -30 202 -24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 12 run setblock -47 210 -47 minecraft:fern keep
execute if score #zs room matches 12 run setblock -46 210 -48 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -46 210 -46 minecraft:fern keep
execute if score #zs room matches 12 run setblock -45 210 -47 minecraft:fern keep
execute if score #zs room matches 12 run setblock -36 209 -47 minecraft:fern keep
execute if score #zs room matches 12 run setblock -35 209 -48 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -34 210 -33 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -33 210 -34 minecraft:fern keep
execute if score #zs room matches 12 run setblock -33 210 -33 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -33 210 -32 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -32 210 -33 minecraft:fern keep
execute if score #zs room matches 12 run setblock -29 209 -49 minecraft:fern keep
execute if score #zs room matches 12 run setblock -28 209 -50 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 12 run setblock -28 210 -38 minecraft:fern keep
execute if score #zs room matches 12 run setblock -28 210 -37 minecraft:fern keep
execute if score #zs room matches 13 positioned -30 202 -31 run function rlk:room/prop/sf_tree
execute if score #zs room matches 13 positioned -40 202 -26 run function rlk:room/prop/sf_giant
execute if score #zs room matches 13 positioned -35 202 -29 run function rlk:room/prop/sf_tree
execute if score #zs room matches 13 positioned -41 202 -35 run function rlk:room/prop/sf_tree_b
return 13
