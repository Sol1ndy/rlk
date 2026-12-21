# 구역 건설 (normal23_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -9 200 -26 -7 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill -12 200 -55 -8 200 -52 minecraft:moss_block
execute if score #zs room matches 5 run fill -11 200 -31 -9 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -11 200 -31 -7 200 -28 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -53 200 -46 -51 200 -44 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 201 -42 -60 204 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -60 204 -53 -60 206 -50 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 207 -48 -60 208 -43 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 -51 -60 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -46 204 -60 -44 206 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -59 204 -60 -58 204 -60 minecraft:granite
execute if score #zs room matches 5 run fill -52 210 -60 -49 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -47 201 -60 -45 204 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -57 207 -60 -57 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -55 209 -41 -54 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -51 205 -41 -48 205 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -51 210 -41 -46 210 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -56 210 -41 -51 210 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -48 206 -41 -48 208 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -43 205 -41 -41 205 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -33 202 -60 -28 204 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 205 -60 -34 206 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -28 208 -60 -26 209 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -60 -35 203 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -38 210 -60 -38 210 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -21 207 -60 -21 208 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -39 205 -41 -38 207 -41 minecraft:granite
execute if score #zs room matches 5 run fill -38 205 -41 -34 205 -41 minecraft:moss_block
execute if score #zs room matches 5 run fill -38 203 -41 -35 206 -41 minecraft:granite
execute if score #zs room matches 5 run fill -38 210 -41 -34 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -25 202 -41 -24 202 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -33 205 -41 -32 208 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 203 -47 -1 205 -44 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 204 -58 -1 206 -54 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 204 -58 -1 206 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -1 210 -46 -1 210 -44 minecraft:andesite
execute if score #zs room matches 5 run fill -1 207 -56 -1 209 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 205 -45 -1 206 -42 minecraft:andesite
execute if score #zs room matches 5 run fill -13 206 -60 -9 209 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 204 -60 -16 205 -60 minecraft:moss_block
execute if score #zs room matches 5 run fill -16 206 -60 -13 207 -60 minecraft:andesite
execute if score #zs room matches 6 run fill -17 209 -60 -15 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -14 209 -60 -9 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 207 -36 -20 208 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -20 210 -36 -20 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -20 204 -33 -20 205 -32 minecraft:moss_block
execute if score #zs room matches 6 run fill -20 201 -25 -20 203 -24 minecraft:moss_block
execute if score #zs room matches 6 run fill -1 208 -34 -1 210 -32 minecraft:moss_block
execute if score #zs room matches 6 run fill -1 209 -28 -1 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 6 run fill -1 201 -37 -1 201 -32 minecraft:andesite
execute if score #zs room matches 6 run fill -9 201 -21 -9 203 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -12 207 -21 -10 209 -21 minecraft:andesite
execute if score #zs room matches 6 run fill -7 208 -21 -2 209 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -12 206 -21 -11 207 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -43 201 -59 -37 201 -59 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -59 -34 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -59 -24 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -58 -48 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -58 -43 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -58 -36 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -57 -51 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -57 -47 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -57 -44 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -57 -35 201 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -56 -45 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -56 -35 201 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -56 -33 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -56 -25 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -55 -46 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -55 -26 201 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -55 -17 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -54 -35 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -54 -22 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -54 -16 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -53 -23 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -53 -21 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -53 -17 201 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -53 -15 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -54 201 -52 -52 201 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -52 -47 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -52 -24 201 -46 minecraft:podzol
execute if score #zs room matches 6 run fill -14 201 -52 -14 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -53 201 -51 -52 201 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -51 -48 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -51 -25 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -51 -13 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -50 -58 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -52 201 -50 -49 201 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -50 -45 201 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -49 -56 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -49 -44 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -49 -36 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -55 201 -48 -55 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -48 -43 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -48 -37 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -48 -15 201 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -12 201 -48 -12 201 -41 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -47 -38 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -47 -23 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -47 -21 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -11 201 -47 -9 201 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -58 201 -46 -57 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -46 -22 201 -44 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -44 -8 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -43 -59 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -7 201 -42 -7 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -6 201 -41 -6 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -40 -13 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -18 201 -39 -17 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -36 -16 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -8 201 -36 -8 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -34 -17 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -34 -14 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -13 201 -33 -11 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -9 201 -33 -9 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -10 201 -32 -10 201 -32 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -59 -32 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -59 -32 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -59 -25 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -26 202 -59 -25 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -58 -38 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -58 -38 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -50 201 -57 -49 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -50 202 -57 -49 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -57 -43 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -57 -43 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -57 -37 201 -57 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -57 -37 202 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -56 -48 201 -52 minecraft:dirt
execute if score #zs room matches 6 run fill -48 202 -56 -48 202 -52 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -56 -44 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -56 -44 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -56 -42 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -56 -42 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -56 -38 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -56 -38 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -56 -26 201 -56 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -56 -26 202 -56 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -55 -47 201 -53 minecraft:dirt
execute if score #zs room matches 6 run fill -47 202 -55 -47 202 -53 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -55 -45 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -45 202 -55 -45 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -35 201 -55 -35 201 -55 minecraft:dirt
execute if score #zs room matches 6 run fill -35 202 -55 -35 202 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -36 201 -54 -36 201 -50 minecraft:dirt
execute if score #zs room matches 6 run fill -36 202 -54 -36 202 -50 minecraft:podzol
execute if score #zs room matches 6 run fill -20 201 -53 -18 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -20 202 -53 -18 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -51 201 -52 -51 201 -51 minecraft:dirt
execute if score #zs room matches 6 run fill -51 202 -52 -51 202 -51 minecraft:podzol
execute if score #zs room matches 6 run fill -21 201 -52 -21 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -21 202 -52 -21 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -17 201 -52 -17 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -17 202 -52 -17 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -51 -43 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -51 -43 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -51 -37 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -37 202 -51 -37 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -22 201 -51 -22 201 -47 minecraft:dirt
execute if score #zs room matches 6 run fill -22 202 -51 -22 202 -47 minecraft:podzol
execute if score #zs room matches 6 run fill -16 201 -51 -16 201 -49 minecraft:dirt
execute if score #zs room matches 6 run fill -16 202 -51 -16 202 -49 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -50 -42 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -50 -42 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -50 -38 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -38 202 -50 -38 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -23 201 -50 -23 201 -48 minecraft:dirt
execute if score #zs room matches 6 run fill -23 202 -50 -23 202 -48 minecraft:podzol
execute if score #zs room matches 6 run fill -15 201 -50 -15 201 -49 minecraft:dirt
execute if score #zs room matches 7 run fill -15 202 -50 -15 202 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -41 201 -49 -39 201 -48 minecraft:dirt
execute if score #zs room matches 7 run fill -41 202 -49 -39 202 -48 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -46 -10 201 -45 minecraft:dirt
execute if score #zs room matches 7 run fill -11 202 -46 -10 202 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -44 -11 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -11 202 -44 -11 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 -44 -9 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -9 202 -44 -9 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 -41 -10 201 -36 minecraft:dirt
execute if score #zs room matches 7 run fill -10 202 -41 -10 202 -36 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -40 -12 201 -34 minecraft:dirt
execute if score #zs room matches 7 run fill -12 202 -40 -12 202 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -16 201 -39 -13 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -16 202 -39 -13 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -8 201 -39 -8 201 -37 minecraft:dirt
execute if score #zs room matches 7 run fill -8 202 -39 -8 202 -37 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 -36 -13 201 -35 minecraft:dirt
execute if score #zs room matches 7 run fill -15 202 -36 -13 202 -35 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -34 -13 201 -34 minecraft:dirt
execute if score #zs room matches 7 run fill -13 202 -34 -13 202 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -31 201 -59 -30 202 -57 minecraft:dirt
execute if score #zs room matches 7 run fill -31 203 -59 -30 203 -57 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -57 -27 202 -57 minecraft:dirt
execute if score #zs room matches 7 run fill -29 203 -57 -27 203 -57 minecraft:podzol
execute if score #zs room matches 7 run fill -41 201 -56 -39 202 -50 minecraft:dirt
execute if score #zs room matches 7 run fill -41 203 -56 -39 203 -50 minecraft:podzol
execute if score #zs room matches 7 run fill -42 201 -55 -42 202 -51 minecraft:dirt
execute if score #zs room matches 7 run fill -42 203 -55 -42 203 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -43 201 -54 -43 202 -52 minecraft:dirt
execute if score #zs room matches 7 run fill -43 203 -54 -43 203 -52 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -53 -37 202 -52 minecraft:dirt
execute if score #zs room matches 7 run fill -38 203 -53 -37 203 -52 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -51 -38 202 -51 minecraft:dirt
execute if score #zs room matches 7 run fill -38 203 -51 -38 203 -51 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 -44 -10 202 -42 minecraft:dirt
execute if score #zs room matches 7 run fill -10 203 -44 -10 203 -42 minecraft:podzol
execute if score #zs room matches 7 run fill -19 201 -24 -19 205 -22 minecraft:andesite
execute if score #zs room matches 7 run fill -19 206 -24 -19 206 -22 minecraft:podzol
execute if score #zs room matches 7 run fill -29 201 -59 -28 207 -58 minecraft:andesite
execute if score #zs room matches 7 run fill -29 208 -59 -28 208 -58 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -58 -27 207 -58 minecraft:andesite
execute if score #zs room matches 7 run fill -27 208 -58 -27 208 -58 minecraft:podzol
execute if score #zs room matches 7 run fill -36 201 -56 -36 207 -55 minecraft:andesite
execute if score #zs room matches 7 run fill -36 208 -56 -36 208 -55 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -48 -59 207 -45 minecraft:andesite
execute if score #zs room matches 7 run fill -59 208 -48 -59 208 -45 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 -34 -9 207 -34 minecraft:andesite
execute if score #zs room matches 7 run fill -9 208 -34 -9 208 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -14 201 -30 -13 207 -29 minecraft:andesite
execute if score #zs room matches 7 run fill -14 208 -30 -13 208 -29 minecraft:podzol
execute if score #zs room matches 7 run fill -27 201 -59 -27 207 -59 minecraft:stone
execute if score #zs room matches 7 run fill -27 208 -59 -27 208 -59 minecraft:podzol
execute if score #zs room matches 7 run fill -37 201 -56 -37 207 -54 minecraft:stone
execute if score #zs room matches 7 run fill -37 208 -56 -37 208 -54 minecraft:podzol
execute if score #zs room matches 7 run fill -15 201 -56 -14 207 -55 minecraft:stone
execute if score #zs room matches 7 run fill -15 208 -56 -14 208 -55 minecraft:podzol
execute if score #zs room matches 7 run fill -38 201 -55 -38 207 -54 minecraft:stone
execute if score #zs room matches 7 run fill -38 208 -55 -38 208 -54 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -49 -59 207 -49 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 -49 -59 208 -49 minecraft:podzol
execute if score #zs room matches 7 run fill -59 201 -44 -59 207 -44 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 -44 -59 208 -44 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 -35 -10 207 -33 minecraft:stone
execute if score #zs room matches 7 run fill -10 208 -35 -10 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -34 -11 207 -34 minecraft:stone
execute if score #zs room matches 7 run fill -11 208 -34 -11 208 -34 minecraft:podzol
execute if score #zs room matches 7 run fill -13 201 -31 -12 207 -31 minecraft:stone
execute if score #zs room matches 7 run fill -13 208 -31 -12 208 -31 minecraft:podzol
execute if score #zs room matches 7 run fill -12 201 -30 -12 207 -30 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -30 -12 208 -30 minecraft:podzol
execute if score #zs room matches 7 positioned -7 201 -25 run function rlk:room/prop/p_lantern
execute if score #zs room matches 7 positioned -24 201 -42 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -18 202 -54 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -17 201 -43 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 7 positioned -8 202 -41 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned -8 201 -48 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -14 202 -33 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -21 203 -52 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned -16 201 -25 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -5 201 -34 run function rlk:room/prop/p_crates
execute if score #zs room matches 7 positioned -14 202 -51 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 7 positioned -11 201 -56 run function rlk:room/prop/p_boulder
execute if score #zs room matches 7 positioned -39 201 -43 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -18 202 -38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -11 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -10 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -4 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -33 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -10 204 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -5 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -43 203 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -5 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -36 203 -54 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -10 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -55 201 -58 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -58 201 -55 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -12 201 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -19 201 -40 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -19 201 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -45 201 -58 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -8 202 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 201 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 7 positioned -46 201 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -7 202 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -46 202 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -34 201 -53 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 positioned -13 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -36 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -34 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 7 positioned -27 201 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 7 run setblock -59 209 -48 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -59 209 -46 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -59 209 -45 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -59 209 -44 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -38 209 -54 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -37 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -55 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -37 209 -54 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -36 209 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 209 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -29 209 -58 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -28 209 -58 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -19 207 -24 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -15 209 -55 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -13 209 -30 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -13 209 -29 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -12 209 -31 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -11 209 -34 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock -10 209 -34 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -9 209 -34 minecraft:short_grass keep
execute if score #zs room matches 8 positioned -37 201 -44 run function rlk:room/prop/p_birch
return 8
