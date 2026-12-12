# 구역 건설 (normal22_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부른다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 6 200 -25 7 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 -35 8 200 -32 minecraft:packed_mud
execute if score #zs room matches 4 run fill 6 200 -56 7 200 -54 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -49 0 210 -49 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 204 -47 0 205 -43 minecraft:stone
execute if score #zs room matches 4 run fill 0 209 -60 0 210 -59 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -56 0 210 -55 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 -45 0 207 -44 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 0 210 -47 0 210 -42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 -58 19 207 -56 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 207 -59 19 208 -56 minecraft:stone
execute if score #zs room matches 4 run fill 19 209 -44 19 210 -42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -44 19 210 -43 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 208 -53 19 208 -51 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 17 210 -60 18 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 -60 1 205 -60 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 2 210 -60 2 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 209 -60 18 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 1 205 -60 3 206 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -29 0 210 -27 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -32 0 210 -31 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 -31 0 210 -31 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 210 -33 0 210 -28 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -33 19 210 -32 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -38 19 210 -35 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 19 207 -38 19 209 -37 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 0 207 -5 0 208 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 210 -8 0 210 -4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -10 0 210 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 -9 0 210 -7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 205 -10 0 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 -14 0 210 -11 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 -14 19 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 -4 19 204 -2 minecraft:stone
execute if score #zs room matches 4 run fill 19 208 -13 19 210 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 201 -7 19 210 -7 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 209 -12 19 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 209 -1 13 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 209 -1 13 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 209 -1 9 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 201 -1 12 210 -1 minecraft:jungle_log
execute if score #zs room matches 4 run fill 8 209 -1 9 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 210 -1 15 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 201 -51 18 201 -51 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -50 1 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -50 9 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -49 6 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -49 18 201 -49 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -26 18 201 -26 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -25 14 201 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -24 12 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -21 6 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -20 3 201 -19 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 -20 8 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -20 18 201 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -19 1 201 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 -19 5 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -18 2 201 -18 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -14 2 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -13 3 201 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -12 4 201 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -11 3 201 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -10 2 201 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -8 1 201 -6 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -50 6 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -50 6 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -50 18 201 -50 minecraft:dirt
execute if score #zs room matches 5 run fill 10 202 -50 18 202 -50 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -25 18 201 -25 minecraft:dirt
execute if score #zs room matches 5 run fill 15 202 -25 18 202 -25 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -24 14 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -24 14 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -24 minecraft:dirt
execute if score #zs room matches 5 run fill 18 202 -24 18 202 -24 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -23 13 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 13 202 -23 13 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -21 18 201 -21 minecraft:dirt
execute if score #zs room matches 5 run fill 14 202 -21 18 202 -21 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 -19 4 201 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 -19 4 202 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 -18 3 201 -14 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 -18 3 202 -14 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -17 2 201 -15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -17 2 202 -15 minecraft:podzol
execute if score #zs room matches 5 run fill 1 201 -13 1 201 -9 minecraft:dirt
execute if score #zs room matches 5 run fill 1 202 -13 1 202 -9 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -12 3 201 -12 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -12 3 202 -12 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 -11 2 201 -11 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 -11 2 202 -11 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -24 17 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 15 203 -24 17 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 14 201 -23 14 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 14 203 -23 14 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 18 201 -23 18 202 -22 minecraft:dirt
execute if score #zs room matches 5 run fill 18 203 -23 18 203 -22 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -36 11 205 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 10 206 -36 11 206 -36 minecraft:podzol
execute if score #zs room matches 5 run fill 10 201 -37 11 205 -37 minecraft:stone
execute if score #zs room matches 5 run fill 10 206 -37 11 206 -37 minecraft:podzol
execute if score #zs room matches 5 run fill 0 186 -57 4 199 -53 minecraft:stone
execute if score #zs room matches 5 run fill 6 186 -57 12 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 14 186 -57 19 199 -53 minecraft:stone
execute if score #zs room matches 6 run fill 0 186 -47 6 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 8 186 -47 13 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 15 186 -47 19 199 -43 minecraft:stone
execute if score #zs room matches 7 run fill 7 186 -18 19 199 -13 minecraft:stone
execute if score #zs room matches 8 run fill 1 186 -56 3 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 1 187 -56 3 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 1 189 -56 3 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 7 186 -56 11 186 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 7 187 -56 11 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 8 run fill 7 189 -56 11 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 15 186 -56 18 186 -54 minecraft:dirt
execute if score #zs room matches 9 run fill 15 187 -56 18 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 15 189 -56 18 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 1 186 -46 5 186 -44 minecraft:dirt
execute if score #zs room matches 9 run fill 1 187 -46 5 188 -44 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 1 189 -46 5 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 9 186 -46 12 186 -44 minecraft:dirt
execute if score #zs room matches 9 run fill 9 187 -46 12 188 -44 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 9 189 -46 12 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 16 186 -46 18 186 -44 minecraft:dirt
execute if score #zs room matches 9 run fill 16 187 -46 18 188 -44 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 16 189 -46 18 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 8 186 -17 18 186 -14 minecraft:dirt
execute if score #zs room matches 9 run fill 8 187 -17 18 188 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 9 run fill 8 189 -17 18 201 -14 minecraft:air
execute if score #zs room matches 10 positioned 3 201 -38 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 11 201 -41 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 16 201 -28 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 4 201 -41 run function rlk:room/prop/sf_tree
execute if score #zs room matches 10 positioned 15 201 -36 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 13 201 -13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned 8 202 -50 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 15 201 -47 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 10 positioned 6 201 -37 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 10 positioned 12 201 -57 run function rlk:room/prop/sf_bush
execute if score #zs room matches 10 positioned 4 202 -49 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 7 201 -16 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 10 positioned 6 201 -25 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 10 positioned 14 201 -59 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 10 positioned 5 201 -53 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 10 positioned 1 201 -5 run function rlk:room/prop/sf_rock
execute if score #zs room matches 10 positioned 10 201 -18 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 10 positioned 5 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 17 203 -50 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 7 201 -40 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 1 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 17 201 -10 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 18 201 -41 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 15 201 -18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 12 201 -34 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 7 201 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 8 201 -41 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 3 203 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 12 201 -32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 6 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 16 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 7 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 17 201 -57 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 6 201 -13 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 6 201 -58 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 9 201 -57 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 1 201 -45 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 15 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 positioned 18 201 -42 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 6 201 -41 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 4 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 10 positioned 15 202 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 9 201 -46 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 13 201 -42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 15 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 9 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 10 positioned 12 201 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 10 positioned 18 201 -19 run function rlk:room/prop/sf_moss
execute if score #zs room matches 10 run setblock 10 207 -37 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 10 207 -36 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 10 run setblock 11 207 -36 minecraft:jungle_leaves[persistent=true] keep
return 10
