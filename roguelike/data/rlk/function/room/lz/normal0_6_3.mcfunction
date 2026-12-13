# 구역 건설 (normal0_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -27 200 -55 -26 200 -52 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -20 200 -59 -18 200 -56 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 -56 -9 200 -55 minecraft:gravel
execute if score #zs room matches 4 run fill -14 200 -59 -10 200 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill -6 200 -46 -5 200 -43 minecraft:gravel
execute if score #zs room matches 4 run fill -4 200 -57 -2 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 -57 -40 200 -56 minecraft:moss_block
execute if score #zs room matches 4 run fill -36 200 -55 -35 200 -54 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -7 200 -56 -5 200 -54 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -11 200 -54 -10 200 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -48 -60 201 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -47 -60 210 -45 minecraft:granite
execute if score #zs room matches 4 run fill -60 201 -49 -60 201 -44 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 201 -59 -60 202 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 208 -54 -60 209 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -48 209 -60 -47 210 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -58 202 -60 -57 203 -60 minecraft:granite
execute if score #zs room matches 4 run fill -49 205 -60 -46 205 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -52 207 -60 -49 207 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -48 206 -41 -43 206 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -49 210 -41 -48 210 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -46 210 -41 -43 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 201 -60 -35 202 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -31 210 -60 -28 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -28 209 -60 -25 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -31 208 -60 -27 209 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -33 203 -60 -29 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -38 201 -41 -35 202 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -37 209 -41 -34 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 202 -41 -25 202 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -25 204 -41 -21 204 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -28 209 -41 -23 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 204 -44 -1 207 -43 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 -46 -1 210 -45 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 -56 -1 204 -55 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 -52 -1 201 -47 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 201 -48 -1 201 -46 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -55 -1 210 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -3 210 -60 -3 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -13 210 -60 -9 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -18 209 -60 -16 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 -41 -18 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -8 209 -41 -7 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 203 -41 -13 205 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -11 207 -41 -6 209 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -7 202 -41 -4 203 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -54 201 -59 -53 201 -59 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -58 -52 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -52 201 -57 -52 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -51 201 -54 -51 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -54 -16 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -53 -21 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -53 -16 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -53 201 -52 -53 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -52 -22 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -52 -13 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 -51 -48 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -51 -13 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -50 -56 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -50 -48 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -50 -38 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -49 -56 201 -49 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -49 -49 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -49 -45 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -49 -39 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -48 -45 201 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -48 -40 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 -47 -44 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -46 -35 201 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -24 201 -46 -23 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -46 -14 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -45 -53 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -32 201 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -45 -21 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -45 -15 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -44 -52 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -44 -45 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -44 -32 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -44 -16 201 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -43 -51 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -43 -47 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -43 -39 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -43 -33 201 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -42 -52 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -42 -48 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -42 -46 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -42 -34 201 -42 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -59 -55 201 -59 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -59 -55 202 -59 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -58 -59 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -58 -59 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -58 -54 201 -58 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -58 -54 202 -58 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -57 -53 201 -57 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -57 -53 202 -57 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -56 -53 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -56 -53 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -53 -54 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -53 -54 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -53 -17 201 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -53 -17 202 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -52 -59 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -59 202 -52 -59 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -52 -55 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -55 202 -52 -55 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -52 -19 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 -52 -19 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -52 -16 201 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -52 -16 202 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -51 -56 201 -51 minecraft:dirt
execute if score #zs room matches 5 run fill -58 202 -51 -56 202 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -51 -21 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 -51 -21 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -51 -14 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -51 -14 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 -50 -50 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 -50 -50 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -49 -48 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -48 202 -49 -48 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -14 201 -49 -14 201 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -14 202 -49 -14 202 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 -48 -47 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 -48 -47 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -48 -39 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -39 202 -48 -39 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -48 -15 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -15 202 -48 -15 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -49 201 -47 -49 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -49 202 -47 -49 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 -47 -46 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 -47 -46 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -46 -38 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -46 -38 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -46 -22 201 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -46 -22 202 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -46 -19 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -20 202 -46 -19 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -46 -16 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -46 -16 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -45 -51 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 -45 -51 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -45 -35 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -45 -35 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -45 -18 201 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -18 202 -45 -18 202 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -44 -51 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 -44 -51 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -44 -38 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -44 -38 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -44 -33 201 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -44 -33 202 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -43 -34 201 -43 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -43 -34 202 -43 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -50 -52 202 -49 minecraft:andesite
execute if score #zs room matches 5 run fill -54 203 -50 -52 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -48 -55 202 -46 minecraft:andesite
execute if score #zs room matches 5 run fill -55 203 -48 -55 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -46 -51 202 -46 minecraft:andesite
execute if score #zs room matches 5 run fill -51 203 -46 -51 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -58 201 -58 -56 202 -52 minecraft:dirt
execute if score #zs room matches 5 run fill -58 203 -58 -56 203 -52 minecraft:podzol
execute if score #zs room matches 5 run fill -59 201 -57 -59 202 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -59 203 -57 -59 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -57 -55 202 -53 minecraft:dirt
execute if score #zs room matches 5 run fill -55 203 -57 -55 203 -53 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -56 -54 202 -54 minecraft:dirt
execute if score #zs room matches 5 run fill -54 203 -56 -54 203 -54 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -52 -18 202 -46 minecraft:dirt
execute if score #zs room matches 5 run fill -18 203 -52 -18 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -20 201 -51 -19 202 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -20 203 -51 -19 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -51 -16 202 -47 minecraft:dirt
execute if score #zs room matches 5 run fill -17 203 -51 -16 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 -49 -15 202 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -15 203 -49 -15 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -45 -38 202 -45 minecraft:dirt
execute if score #zs room matches 5 run fill -38 203 -45 -38 203 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -44 -35 202 -44 minecraft:dirt
execute if score #zs room matches 5 run fill -37 203 -44 -35 203 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -51 -51 202 -51 minecraft:stone
execute if score #zs room matches 5 run fill -55 203 -51 -51 203 -51 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -50 -55 202 -49 minecraft:stone
execute if score #zs room matches 5 run fill -55 203 -50 -55 203 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -50 -51 202 -47 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 -50 -51 203 -47 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -48 -52 202 -46 minecraft:stone
execute if score #zs room matches 5 run fill -54 203 -48 -52 203 -46 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -57 -29 206 -56 minecraft:andesite
execute if score #zs room matches 5 run fill -30 207 -57 -29 207 -56 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 -56 -50 206 -55 minecraft:stone
execute if score #zs room matches 5 run fill -51 207 -56 -50 207 -55 minecraft:podzol
execute if score #zs room matches 5 positioned -9 201 -49 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 5 positioned -19 203 -45 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 5 positioned -59 201 -45 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 5 positioned -15 203 -47 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -57 204 -55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -33 201 -56 run function rlk:room/prop/p_lantern
execute if score #zs room matches 5 positioned -51 203 -45 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 5 positioned -6 201 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -47 201 -50 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -51 202 -42 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -19 203 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -59 201 -44 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -57 201 -45 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -5 201 -43 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -31 201 -57 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 -46 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -49 201 -59 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -43 201 -47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -30 201 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -56 203 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -35 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -15 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -41 201 -49 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -44 201 -58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -6 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -42 201 -47 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -44 202 -46 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -33 201 -42 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -25 201 -54 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -56 204 -53 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -12 201 -46 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -31 201 -50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 run setblock -51 208 -56 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -51 208 -55 minecraft:short_grass keep
execute if score #zs room matches 5 run setblock -50 208 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -30 208 -57 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -30 208 -56 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -29 208 -57 minecraft:azalea_leaves[persistent=true] keep
return 6
