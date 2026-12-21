# 구역 건설 (normal22_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -8 200 -29 -6 200 -27 minecraft:moss_block
execute if score #zs room matches 4 run fill -23 200 -40 -22 200 -39 minecraft:moss_block
execute if score #zs room matches 4 run fill -33 200 -43 -29 200 -40 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -38 200 -43 -34 200 -41 minecraft:packed_mud
execute if score #zs room matches 4 run fill -40 210 -45 -40 210 -42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -47 -40 210 -46 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -59 -40 210 -58 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -40 201 -48 -40 210 -48 minecraft:jungle_log
execute if score #zs room matches 4 run fill -40 210 -53 -40 210 -48 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -54 -40 210 -52 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 210 -51 -21 210 -46 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 201 -56 -21 210 -56 minecraft:jungle_log
execute if score #zs room matches 4 run fill -21 208 -44 -21 210 -42 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -28 210 -60 -25 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -24 206 -60 -22 206 -60 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -29 209 -60 -24 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -33 204 -60 -29 206 -60 minecraft:stone
execute if score #zs room matches 4 run fill -40 207 -60 -40 208 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -38 209 -60 -34 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -38 -40 210 -35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 205 -36 -40 207 -35 minecraft:stone
execute if score #zs room matches 4 run fill -40 209 -40 -40 210 -38 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 209 -29 -40 210 -29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -36 204 -21 -31 205 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -31 201 -21 -31 210 -21 minecraft:jungle_log
execute if score #zs room matches 4 run fill -36 210 -21 -36 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 204 -34 -1 206 -34 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -1 201 -40 -1 210 -40 minecraft:jungle_log
execute if score #zs room matches 4 run fill -1 205 -32 -1 208 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -1 201 -33 -1 210 -33 minecraft:jungle_log
execute if score #zs room matches 4 run fill -17 209 -40 -16 210 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -10 205 -40 -8 208 -40 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -8 201 -40 -8 210 -40 minecraft:jungle_log
execute if score #zs room matches 4 run fill -15 207 -40 -14 208 -40 minecraft:stone
execute if score #zs room matches 4 run fill -14 210 -40 -13 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 210 -40 -14 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -2 205 -21 -1 205 -21 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -11 210 -21 -9 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -15 210 -21 -13 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 -21 -13 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -52 -31 201 -52 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -51 -37 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -31 201 -51 -31 201 -48 minecraft:podzol
execute if score #zs room matches 4 run fill -38 201 -50 -38 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -50 -30 201 -50 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -48 -36 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -48 -32 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -47 -33 201 -47 minecraft:podzol
execute if score #zs room matches 4 run fill -34 201 -46 -34 201 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -23 201 -30 -23 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -29 -35 201 -26 minecraft:podzol
execute if score #zs room matches 4 run fill -24 201 -29 -24 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -22 201 -29 -16 201 -29 minecraft:podzol
execute if score #zs room matches 4 run fill -36 201 -28 -36 201 -23 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -28 -16 201 -28 minecraft:podzol
execute if score #zs room matches 4 run fill -37 201 -27 -37 201 -22 minecraft:podzol
execute if score #zs room matches 4 run fill -25 201 -27 -25 201 -25 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -27 -15 201 -27 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -26 -17 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -25 -27 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -24 -27 201 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -29 201 -23 -29 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -23 -22 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -28 201 -22 -28 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -22 -19 201 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -51 -32 201 -49 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -51 -32 202 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -48 -33 201 -48 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -48 -33 202 -48 minecraft:podzol
execute if score #zs room matches 5 run fill -22 201 -28 -18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -22 202 -28 -18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -23 201 -27 -23 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill -23 202 -27 -23 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill -17 201 -27 -17 201 -27 minecraft:dirt
execute if score #zs room matches 5 run fill -17 202 -27 -17 202 -27 minecraft:podzol
execute if score #zs room matches 5 run fill -35 201 -25 -35 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -35 202 -25 -35 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -24 -29 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -24 -29 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -23 -30 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -34 202 -23 -30 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -21 201 -23 -19 201 -23 minecraft:dirt
execute if score #zs room matches 5 run fill -21 202 -23 -19 202 -23 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -22 -36 201 -22 minecraft:dirt
execute if score #zs room matches 5 run fill -36 202 -22 -36 202 -22 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -48 -39 205 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -39 206 -48 -39 206 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -31 -36 205 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -37 206 -31 -36 206 -31 minecraft:podzol
execute if score #zs room matches 5 run fill -36 201 -30 -36 205 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -36 206 -30 -36 206 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -39 201 -50 -39 205 -49 minecraft:stone
execute if score #zs room matches 5 run fill -39 206 -50 -39 206 -49 minecraft:podzol
execute if score #zs room matches 5 run fill -37 201 -30 -37 205 -30 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 -30 -37 206 -30 minecraft:podzol
execute if score #zs room matches 5 run fill -9 201 -37 -8 206 -36 minecraft:stone
execute if score #zs room matches 5 run fill -9 207 -37 -8 207 -36 minecraft:podzol
execute if score #zs room matches 5 run fill -34 201 -45 -34 207 -45 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -34 208 -45 -34 208 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -33 201 -46 -33 207 -44 minecraft:stone
execute if score #zs room matches 5 run fill -33 208 -46 -33 208 -44 minecraft:podzol
execute if score #zs room matches 5 run fill -32 201 -45 -32 207 -45 minecraft:stone
execute if score #zs room matches 5 run fill -32 208 -45 -32 208 -45 minecraft:podzol
execute if score #zs room matches 5 run fill -28 186 -60 -23 199 -55 minecraft:stone
execute if score #zs room matches 5 run fill -28 186 -53 -23 199 -46 minecraft:stone
execute if score #zs room matches 6 run fill -28 186 -44 -23 199 -40 minecraft:stone
execute if score #zs room matches 6 run fill -40 186 -41 -32 199 -35 minecraft:stone
execute if score #zs room matches 7 run fill -21 186 -40 -13 199 -31 minecraft:stone
execute if score #zs room matches 8 run fill -27 186 -59 -24 186 -56 minecraft:dirt
execute if score #zs room matches 8 run fill -27 187 -59 -24 188 -56 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -59 -24 201 -56 minecraft:air
execute if score #zs room matches 8 run fill -27 186 -52 -24 186 -47 minecraft:dirt
execute if score #zs room matches 8 run fill -27 187 -52 -24 188 -47 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill -27 189 -52 -24 201 -47 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -43 -24 186 -41 minecraft:dirt
execute if score #zs room matches 9 run fill -27 187 -43 -24 188 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill -27 189 -43 -24 201 -41 minecraft:air
execute if score #zs room matches 9 run fill -39 186 -40 -33 186 -36 minecraft:dirt
execute if score #zs room matches 9 run fill -39 187 -40 -33 188 -36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill -39 189 -40 -33 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -20 186 -39 -14 186 -32 minecraft:dirt
execute if score #zs room matches 9 run fill -20 187 -39 -14 188 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 10 run fill -20 189 -39 -14 201 -32 minecraft:air
execute if score #zs room matches 10 positioned -13 201 -29 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -30 201 -42 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -37 202 -52 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned -34 201 -56 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned -19 201 -31 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned -30 201 -39 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned -31 202 -50 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned -10 201 -30 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 10 positioned -4 201 -24 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned -20 203 -27 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned -7 201 -31 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned -29 201 -47 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned -8 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -26 201 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -25 201 -28 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -38 201 -30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -8 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -4 201 -33 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -10 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -27 201 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -37 202 -50 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -35 202 -26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -16 201 -34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -39 201 -41 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -21 201 -40 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -18 201 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned -36 201 -53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -34 201 -26 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -39 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -23 201 -59 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -28 201 -52 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -17 203 -27 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -13 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -2 201 -34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned -33 201 -42 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned -24 201 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -12 201 -35 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned -25 201 -28 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 run setblock -39 207 -50 minecraft:fern keep
execute if score #zs room matches 10 run setblock -39 207 -49 minecraft:fern keep
execute if score #zs room matches 10 run setblock -39 207 -48 minecraft:fern keep
execute if score #zs room matches 10 run setblock -37 207 -31 minecraft:fern keep
execute if score #zs room matches 10 run setblock -37 207 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -36 207 -31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -36 207 -30 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 209 -46 minecraft:fern keep
execute if score #zs room matches 10 run setblock -33 209 -45 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -33 209 -44 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -32 209 -45 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock -9 208 -37 minecraft:fern keep
execute if score #zs room matches 10 run setblock -8 208 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 11 positioned -26 201 -36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned -24 201 -35 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 11 positioned -25 201 -33 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned -37 201 -55 run function rlk:room/prop/sf_tree
execute if score #zs room matches 11 positioned -24 201 -35 run function rlk:room/prop/sf_fern
return 11
