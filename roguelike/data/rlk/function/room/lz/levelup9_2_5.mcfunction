# 구역 건설 (levelup9_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -20 -41 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -19 -41 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -41 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -40 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 0 -21 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 19 -22 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -40 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -49 200 -19 -47 200 -16 minecraft:packed_mud
execute if score #zs room matches 4 run fill -38 200 -8 -36 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -38 200 13 -36 200 15 minecraft:moss_block
execute if score #zs room matches 4 run fill -35 200 16 -34 200 18 minecraft:packed_mud
execute if score #zs room matches 4 run fill -42 200 -1 -41 200 0 minecraft:packed_mud
execute if score #zs room matches 4 run fill -36 200 -5 -32 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 -10 -22 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 209 -5 -60 210 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -7 -60 210 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 210 -3 -60 210 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 -8 -60 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -59 210 -20 -58 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -53 210 -20 -48 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -20 -55 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -47 210 -20 -47 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 204 7 -60 207 9 minecraft:stone
execute if score #zs room matches 5 run fill -60 206 6 -60 208 9 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 2 -60 210 6 minecraft:stone
execute if score #zs room matches 5 run fill -60 206 17 -60 209 17 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 209 3 -60 210 8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 11 -60 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -50 201 19 -50 210 19 minecraft:jungle_log
execute if score #zs room matches 5 run fill -60 205 19 -57 205 19 minecraft:stone
execute if score #zs room matches 5 run fill -60 202 19 -57 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 203 -17 -21 204 -12 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 202 -17 -21 205 -16 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 201 -17 -21 210 -17 minecraft:jungle_log
execute if score #zs room matches 5 run fill -36 201 -20 -32 201 -20 minecraft:stone
execute if score #zs room matches 5 run fill -30 210 -20 -30 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -25 203 -20 -21 204 -20 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -21 201 4 -21 210 4 minecraft:jungle_log
execute if score #zs room matches 5 run fill -21 210 16 -21 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 205 9 -21 207 14 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -21 209 4 -21 210 7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 210 12 -21 210 14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -27 210 19 -23 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -33 210 19 -31 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 19 -35 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -41 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -19 -41 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -36 201 -19 -34 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -19 -22 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -18 -37 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -18 -32 201 -17 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -17 -39 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 -17 -31 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -16 -38 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -16 -32 201 -16 minecraft:podzol
execute if score #zs room matches 5 run fill -57 201 -15 -57 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -40 201 -15 -40 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -30 201 -15 -30 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -14 -48 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill -56 201 -13 -55 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 -13 -48 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -12 -38 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -12 -32 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -11 -54 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -11 -37 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -11 -33 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -55 201 -10 -55 201 -10 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -10 -49 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -10 -34 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 -8 -50 201 -8 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 0 -30 201 1 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 1 -45 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 1 -32 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 2 -52 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 2 -33 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 2 -27 201 2 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 3 -53 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 3 -51 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 3 -45 201 4 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 3 -34 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 3 -26 201 3 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 4 -54 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -27 201 4 -27 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 5 -42 201 5 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 6 -41 201 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 6 -32 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 6 -28 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 7 -48 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 7 -41 201 7 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 7 -29 201 8 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 8 -47 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -41 201 8 -40 201 10 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 11 -41 201 12 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 12 -43 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 13 -44 201 14 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 13 -42 201 13 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -17 -34 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -17 -34 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -16 -37 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -37 202 -16 -37 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -16 -33 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -33 202 -16 -33 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -38 201 -15 -38 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -38 202 -15 -38 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -15 -32 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 -15 -32 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill -54 201 -13 -49 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill -54 202 -13 -49 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill -53 201 -11 -49 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill -53 202 -11 -49 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill -31 201 2 -30 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -31 202 2 -30 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 3 -46 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -50 202 3 -46 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 3 -32 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -32 202 3 -32 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 3 -28 201 5 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 3 -28 202 5 minecraft:podzol
execute if score #zs room matches 5 run fill -51 201 4 -51 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -51 202 4 -51 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -52 201 5 -52 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -52 202 5 -52 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -45 201 5 -45 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -45 202 5 -45 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -44 201 6 -44 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -44 202 6 -44 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 6 -29 201 6 minecraft:dirt
execute if score #zs room matches 5 run fill -29 202 6 -29 202 6 minecraft:podzol
execute if score #zs room matches 5 run fill -47 201 7 -46 201 7 minecraft:dirt
execute if score #zs room matches 5 run fill -47 202 7 -46 202 7 minecraft:podzol
execute if score #zs room matches 5 run fill -43 201 7 -43 201 11 minecraft:dirt
execute if score #zs room matches 5 run fill -43 202 7 -43 202 11 minecraft:podzol
execute if score #zs room matches 5 run fill -46 201 8 -46 201 12 minecraft:dirt
execute if score #zs room matches 5 run fill -46 202 8 -46 202 12 minecraft:podzol
execute if score #zs room matches 5 run fill -42 201 8 -42 201 10 minecraft:dirt
execute if score #zs room matches 5 run fill -42 202 8 -42 202 10 minecraft:podzol
execute if score #zs room matches 5 run fill -50 201 18 -49 206 18 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -50 207 18 -49 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -48 201 18 -48 206 18 minecraft:stone
execute if score #zs room matches 5 run fill -48 207 18 -48 207 18 minecraft:podzol
execute if score #zs room matches 5 run fill -28 186 -20 -24 199 -8 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -6 -24 199 0 minecraft:stone
execute if score #zs room matches 7 run fill -55 186 9 -49 199 14 minecraft:stone
execute if score #zs room matches 7 run fill -27 186 -19 -25 186 -9 minecraft:dirt
execute if score #zs room matches 7 run fill -27 187 -19 -25 188 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 7 run fill -27 189 -19 -25 201 -9 minecraft:air
execute if score #zs room matches 8 run fill -27 186 -5 -25 186 -1 minecraft:dirt
execute if score #zs room matches 8 run fill -27 187 -5 -25 188 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -5 -25 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -54 186 10 -50 186 13 minecraft:dirt
execute if score #zs room matches 8 run fill -54 187 10 -50 188 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -54 189 10 -50 201 13 minecraft:air
execute if score #zs room matches 8 positioned -32 201 14 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 8 positioned -49 201 15 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 8 positioned -49 201 -7 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 8 positioned -31 201 -10 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 8 positioned -50 201 8 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -28 201 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 8 positioned -43 201 -16 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -59 201 -11 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 8 positioned -57 201 15 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -56 201 -1 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 8 positioned -53 203 -12 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 8 positioned -42 201 -10 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 8 positioned -33 203 -13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -56 201 -5 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 8 positioned -52 201 -5 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 8 positioned -34 203 -15 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 8 positioned -46 203 6 run function rlk:room/prop/sf_bush
execute if score #zs room matches 8 positioned -27 201 0 run function rlk:room/prop/sf_rock
execute if score #zs room matches 8 positioned -36 201 6 run function rlk:room/prop/sf_rock
execute if score #zs room matches 8 positioned -59 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -57 202 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -40 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -45 202 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -31 201 -18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -32 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -48 202 -13 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -56 201 0 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -47 201 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -31 203 3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -48 203 4 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -47 202 13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -37 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -23 201 6 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -31 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -55 201 -3 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -34 202 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -23 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -59 201 -13 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -49 202 2 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -39 202 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -50 202 7 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -25 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -42 201 17 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -37 201 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -33 201 -1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -31 203 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -38 201 11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -37 201 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -23 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -26 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -32 201 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -54 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -24 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -57 201 9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -55 201 11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -42 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 8 positioned -30 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 positioned -52 201 15 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -39 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 8 positioned -31 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 8 positioned -31 202 -12 run function rlk:room/prop/p_litter
execute if score #zs room matches 8 run setblock -49 208 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock -48 208 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 positioned -34 201 -3 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 9 positioned -45 201 -7 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -36 201 16 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -37 201 9 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -25 201 16 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -44 201 -12 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 9 positioned -30 201 12 run function rlk:room/prop/sf_tree
execute if score #zs room matches 9 positioned -36 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -36 201 9 run function rlk:room/prop/sf_flower
return 9
