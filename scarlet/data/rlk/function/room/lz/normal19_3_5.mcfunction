# 구역 건설 (normal19_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 201 -60 -22 209 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -21 -22 209 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -51 200 -37 -47 200 -36 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -53 200 -22 -51 200 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -58 200 -20 -56 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -57 200 -32 -54 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -53 200 -18 -49 200 -15 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -59 200 -32 -55 200 -31 minecraft:moss_block
execute if score #zs room matches 5 run fill -43 200 -24 -41 200 -21 minecraft:packed_mud
execute if score #zs room matches 5 run fill -30 200 -25 -28 200 -22 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -54 200 -31 -50 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 203 -33 -60 205 -30 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 205 -37 -60 205 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -60 209 -30 -60 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 203 -37 -60 205 -37 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 209 -30 -60 210 -30 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -46 201 -40 -46 210 -40 minecraft:jungle_log
execute if score #zs room matches 5 run fill -43 202 -40 -43 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -59 203 -40 -58 203 -40 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 209 -19 -60 210 -18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 209 -6 -60 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 205 -18 -60 207 -17 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 201 -4 -60 210 -4 minecraft:jungle_log
execute if score #zs room matches 5 run fill -41 210 -5 -41 210 -3 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -41 209 -16 -41 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 210 -4 -41 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -41 206 -12 -41 206 -8 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -41 210 -9 -41 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -57 204 -1 -55 206 -1 minecraft:stone
execute if score #zs room matches 5 run fill -60 210 -1 -59 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -60 201 -1 -60 201 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -48 203 -1 -45 203 -1 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -60 210 -1 -58 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -49 209 -1 -46 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 205 -53 -40 206 -51 minecraft:mud_bricks
execute if score #zs room matches 5 run fill -40 206 -57 -40 206 -52 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -40 209 -46 -40 210 -44 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 208 -58 -40 210 -53 minecraft:stone
execute if score #zs room matches 5 run fill -40 210 -50 -40 210 -49 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 5 run fill -21 202 -46 -21 204 -42 minecraft:stone
execute if score #zs room matches 5 run fill -21 209 -46 -21 210 -44 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -21 210 -56 -21 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -21 207 -45 -21 210 -42 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -21 210 -56 -21 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -34 201 -60 -34 210 -60 minecraft:jungle_log
execute if score #zs room matches 6 run fill -27 209 -60 -24 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -32 210 -60 -30 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -21 209 -35 -21 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -21 201 -32 -21 210 -32 minecraft:jungle_log
execute if score #zs room matches 6 run fill -21 209 -26 -21 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -25 210 -21 -21 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -28 209 -21 -28 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -36 210 -21 -33 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -39 201 -59 -36 201 -58 minecraft:podzol
execute if score #zs room matches 6 run fill -37 201 -57 -36 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -38 201 -54 -38 201 -54 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -43 -28 201 -43 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -42 -31 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -42 -27 201 -42 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -41 -33 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -41 -26 201 -40 minecraft:podzol
execute if score #zs room matches 6 run fill -34 201 -39 -34 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -39 -26 201 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -38 -33 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -38 -27 201 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -36 -31 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -36 -28 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -35 -44 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -35 -29 201 -35 minecraft:podzol
execute if score #zs room matches 6 run fill -45 201 -34 -45 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -34 -42 201 -34 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -33 -41 201 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -32 -41 201 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -27 -44 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -40 201 -27 -39 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -27 -24 201 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -26 -40 201 -26 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -25 -41 201 -25 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -20 -42 201 -8 minecraft:podzol
execute if score #zs room matches 6 run fill -46 201 -19 -45 201 -9 minecraft:podzol
execute if score #zs room matches 6 run fill -47 201 -18 -47 201 -10 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -17 -48 201 -11 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -42 -30 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -30 202 -42 -30 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -32 201 -41 -31 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -32 202 -41 -31 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -29 201 -41 -28 201 -38 minecraft:dirt
execute if score #zs room matches 6 run fill -29 202 -41 -28 202 -38 minecraft:podzol
execute if score #zs room matches 6 run fill -33 201 -39 -33 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -33 202 -39 -33 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -39 -27 201 -39 minecraft:dirt
execute if score #zs room matches 6 run fill -27 202 -39 -27 202 -39 minecraft:podzol
execute if score #zs room matches 6 run fill -28 201 -37 -28 201 -37 minecraft:dirt
execute if score #zs room matches 6 run fill -28 202 -37 -28 202 -37 minecraft:podzol
execute if score #zs room matches 6 run fill -44 201 -33 -43 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -44 202 -33 -43 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -42 201 -32 -42 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -42 202 -32 -42 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -25 201 -28 -25 201 -28 minecraft:dirt
execute if score #zs room matches 6 run fill -25 202 -28 -25 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -43 201 -27 -43 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -43 202 -27 -43 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -41 201 -27 -41 201 -27 minecraft:dirt
execute if score #zs room matches 6 run fill -41 202 -27 -41 202 -27 minecraft:podzol
execute if score #zs room matches 6 run fill -24 201 -28 -24 201 -28 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -24 202 -28 -24 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -26 201 -28 -26 201 -28 minecraft:stone
execute if score #zs room matches 6 run fill -26 202 -28 -26 202 -28 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -32 -22 202 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -27 203 -32 -22 203 -29 minecraft:podzol
execute if score #zs room matches 6 run fill -27 201 -33 -22 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 -33 -22 203 -33 minecraft:podzol
execute if score #zs room matches 6 run fill -48 201 -2 -46 205 -2 minecraft:stone
execute if score #zs room matches 6 run fill -48 206 -2 -46 206 -2 minecraft:podzol
execute if score #zs room matches 6 run fill -59 201 -28 -58 206 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -59 207 -28 -58 207 -23 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -56 -38 207 -55 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -39 208 -56 -38 208 -55 minecraft:podzol
execute if score #zs room matches 6 run fill -30 201 -37 -29 207 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -30 208 -37 -29 208 -36 minecraft:podzol
execute if score #zs room matches 6 run fill -39 201 -57 -38 207 -57 minecraft:stone
execute if score #zs room matches 6 run fill -39 208 -57 -38 208 -57 minecraft:podzol
execute if score #zs room matches 6 run fill -40 186 -51 -30 199 -46 minecraft:stone
execute if score #zs room matches 7 run fill -54 186 -21 -50 199 -11 minecraft:stone
execute if score #zs room matches 8 run fill -39 186 -50 -31 186 -47 minecraft:dirt
execute if score #zs room matches 8 run fill -39 187 -50 -31 188 -47 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 9 run fill -53 186 -20 -51 186 -12 minecraft:dirt
execute if score #zs room matches 9 run fill -53 187 -20 -51 188 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 9 positioned -48 202 -17 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned -36 201 -32 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 9 positioned -22 201 -40 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned -56 201 -8 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned -24 201 -26 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned -54 201 -21 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned -35 201 -55 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned -36 201 -41 run function rlk:room/prop/sf_bush
execute if score #zs room matches 9 positioned -55 201 -24 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned -59 201 -19 run function rlk:room/prop/sf_rock
execute if score #zs room matches 9 positioned -40 201 -24 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned -45 202 -13 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 9 positioned -27 201 -53 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned -51 201 -9 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned -29 201 -56 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 9 positioned -37 201 -30 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 9 positioned -57 201 -14 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 9 positioned -50 201 -23 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 9 positioned -26 201 -43 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 9 positioned -28 203 -40 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -29 201 -57 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -43 202 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -58 201 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -43 202 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -30 201 -46 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -33 201 -53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -52 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -43 202 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -43 201 -24 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -39 201 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -37 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -37 201 -46 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -31 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -35 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -32 201 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -53 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -52 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -44 201 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -52 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -39 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -23 201 -57 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -57 201 -38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -24 201 -39 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -44 201 -21 run function rlk:room/prop/p_litter
execute if score #zs room matches 9 positioned -52 201 -22 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -33 201 -51 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -50 201 -8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -37 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -50 201 -20 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -59 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -26 204 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -37 201 -26 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -26 204 -33 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -35 201 -24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -49 201 -37 run function rlk:room/prop/sf_moss
execute if score #zs room matches 9 positioned -28 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -55 201 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 9 positioned -34 201 -53 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 positioned -59 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 9 run setblock -59 208 -28 minecraft:fern keep
execute if score #zs room matches 9 run setblock -59 208 -26 minecraft:fern keep
execute if score #zs room matches 9 run setblock -59 208 -24 minecraft:fern keep
execute if score #zs room matches 9 run setblock -59 208 -23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -24 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -58 208 -23 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -48 207 -2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -39 209 -55 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 9 run setblock -38 209 -56 minecraft:fern keep
execute if score #zs room matches 9 run setblock -38 209 -55 minecraft:fern keep
execute if score #zs room matches 9 run setblock -30 209 -37 minecraft:fern keep
execute if score #zs room matches 9 run setblock -30 209 -36 minecraft:fern keep
execute if score #zs room matches 9 run setblock -29 209 -37 minecraft:fern keep
execute if score #zs room matches 9 run setblock -29 209 -36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 positioned -28 201 -47 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned -49 201 -25 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 10 positioned -34 201 -29 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 10 positioned -34 201 -29 run function rlk:room/prop/sf_moss
return 10
