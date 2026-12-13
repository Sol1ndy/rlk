# 구역 건설 (first1_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 214 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -40 19 214 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -40 18 214 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -39 18 213 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 214 -39 18 214 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -20 0 214 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 -20 19 214 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 -1 18 214 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 -20 18 213 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 214 -20 18 214 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 7 205 -21 11 205 -18 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 7 205 -18 9 205 -16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 12 205 -38 13 205 -37 minecraft:moss_block
execute if score #zs room matches 3 run fill 14 205 -21 15 205 -19 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill 0 201 -40 0 202 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 214 -30 0 215 -29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 215 -22 0 215 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 202 -40 0 202 -38 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -26 0 215 -26 minecraft:jungle_log
execute if score #zs room matches 3 run fill 19 209 -23 19 212 -23 minecraft:stone
execute if score #zs room matches 3 run fill 19 214 -23 19 215 -23 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 214 -30 19 215 -26 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 11 204 -40 14 207 -40 minecraft:stone
execute if score #zs room matches 3 run fill 16 214 -40 19 215 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 215 -40 1 215 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 215 -40 12 215 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 9 214 -40 10 215 -40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 202 -40 16 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 214 -13 0 215 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 214 -10 0 215 -5 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 214 -20 0 215 -17 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 -17 0 211 -12 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 215 -12 0 215 -9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 212 -13 0 214 -8 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 19 215 -18 19 215 -13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -8 19 215 -8 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 204 -10 19 206 -5 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 19 215 -14 19 215 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 214 -13 19 215 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 214 -3 19 215 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 215 -1 1 215 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 215 -1 8 215 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 210 -1 9 211 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 15 201 -1 15 215 -1 minecraft:jungle_log
execute if score #zs room matches 4 run fill 1 210 -1 3 212 -1 minecraft:stone
execute if score #zs room matches 4 run fill 15 201 -1 15 215 -1 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 215 -40 0 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 215 -40 19 215 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 215 -40 18 215 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 215 -39 18 215 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 215 -20 0 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 215 -20 19 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 215 -1 18 215 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 215 -20 18 215 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -39 15 204 -33 minecraft:dirt
execute if score #zs room matches 4 run fill 1 205 -39 15 205 -33 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -32 10 204 -20 minecraft:dirt
execute if score #zs room matches 5 run fill 1 205 -32 10 205 -20 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 -30 11 204 -16 minecraft:dirt
execute if score #zs room matches 5 run fill 11 205 -30 11 205 -16 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -29 13 204 -28 minecraft:dirt
execute if score #zs room matches 5 run fill 12 205 -29 13 205 -28 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 -28 18 204 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 16 205 -28 18 205 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 -27 12 204 -13 minecraft:dirt
execute if score #zs room matches 5 run fill 12 205 -27 12 205 -13 minecraft:podzol
execute if score #zs room matches 5 run fill 15 201 -26 15 204 -2 minecraft:dirt
execute if score #zs room matches 5 run fill 15 205 -26 15 205 -2 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 -25 14 204 -12 minecraft:dirt
execute if score #zs room matches 6 run fill 13 205 -25 14 205 -12 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -19 10 204 -17 minecraft:dirt
execute if score #zs room matches 6 run fill 3 205 -19 10 205 -17 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -16 10 204 -16 minecraft:dirt
execute if score #zs room matches 6 run fill 6 205 -16 10 205 -16 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -11 14 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 14 205 -11 14 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -10 11 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 11 205 -10 11 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 13 201 -10 13 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 13 205 -10 13 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 10 201 -9 10 204 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 10 205 -9 10 205 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -9 12 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 12 205 -9 12 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -8 2 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 1 205 -8 2 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -8 9 204 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -8 9 205 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -7 8 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 3 205 -7 8 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -4 10 204 -3 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -4 10 205 -3 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -2 9 204 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 9 205 -2 9 205 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -39 16 205 -33 minecraft:dirt
execute if score #zs room matches 6 run fill 16 206 -39 16 206 -33 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -32 15 205 -32 minecraft:dirt
execute if score #zs room matches 6 run fill 11 206 -32 15 206 -32 minecraft:podzol
execute if score #zs room matches 6 run fill 11 201 -31 12 205 -31 minecraft:dirt
execute if score #zs room matches 6 run fill 11 206 -31 12 206 -31 minecraft:podzol
execute if score #zs room matches 6 run fill 12 201 -30 14 205 -30 minecraft:dirt
execute if score #zs room matches 6 run fill 12 206 -30 14 206 -30 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -30 18 205 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 18 206 -30 18 206 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 14 201 -29 17 205 -29 minecraft:dirt
execute if score #zs room matches 6 run fill 14 206 -29 17 206 -29 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -19 2 205 -9 minecraft:dirt
execute if score #zs room matches 6 run fill 1 206 -19 2 206 -9 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -16 5 205 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 3 206 -16 5 206 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -15 11 205 -14 minecraft:dirt
execute if score #zs room matches 6 run fill 6 206 -15 11 206 -14 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -13 11 205 -12 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -13 11 206 -12 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -11 10 205 -10 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -11 10 206 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -10 3 205 -8 minecraft:dirt
execute if score #zs room matches 7 run fill 3 206 -10 3 206 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -9 9 205 -9 minecraft:dirt
execute if score #zs room matches 7 run fill 9 206 -9 9 206 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -39 18 206 -38 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -39 18 207 -38 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -37 17 206 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -37 17 207 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 16 201 -32 16 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 16 207 -32 16 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 18 201 -32 18 206 -31 minecraft:dirt
execute if score #zs room matches 7 run fill 18 207 -32 18 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -31 15 206 -31 minecraft:dirt
execute if score #zs room matches 7 run fill 13 207 -31 15 207 -31 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -31 17 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 17 207 -31 17 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -30 15 206 -30 minecraft:dirt
execute if score #zs room matches 7 run fill 15 207 -30 15 207 -30 minecraft:podzol
execute if score #zs room matches 7 run fill 3 201 -13 3 206 -11 minecraft:dirt
execute if score #zs room matches 7 run fill 3 207 -13 3 207 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 18 201 -37 18 207 -33 minecraft:dirt
execute if score #zs room matches 7 run fill 18 208 -37 18 208 -33 minecraft:podzol
execute if score #zs room matches 7 run fill 17 201 -32 17 207 -32 minecraft:dirt
execute if score #zs room matches 7 run fill 17 208 -32 17 208 -32 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -13 8 207 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 4 208 -13 8 208 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -12 8 207 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 6 208 -12 8 208 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -10 5 207 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 4 208 -10 5 208 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 4 201 -12 5 207 -11 minecraft:stone
execute if score #zs room matches 7 run fill 4 208 -12 5 208 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 6 201 -8 8 207 -8 minecraft:stone
execute if score #zs room matches 7 run fill 6 208 -8 8 208 -8 minecraft:podzol
execute if score #zs room matches 7 run fill 10 201 -2 14 210 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 10 211 -2 14 211 -2 minecraft:podzol
execute if score #zs room matches 7 run fill 14 201 -28 14 211 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 14 212 -28 14 212 -26 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -27 13 211 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 13 212 -27 13 212 -26 minecraft:podzol
execute if score #zs room matches 7 run fill 12 201 -12 12 211 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 12 212 -12 12 212 -10 minecraft:podzol
execute if score #zs room matches 7 run fill 11 201 -11 11 211 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 11 212 -11 11 212 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 13 201 -11 13 211 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 13 212 -11 13 212 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -6 10 211 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 9 212 -6 10 212 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 15 201 -28 15 211 -27 minecraft:stone
execute if score #zs room matches 7 run fill 15 212 -28 15 212 -27 minecraft:podzol
execute if score #zs room matches 7 positioned 10 206 -35 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned 7 206 -33 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 6 206 -28 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 4 206 -4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned 6 209 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 2 206 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 8 206 -34 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 13 206 -35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 5 209 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 4 206 -27 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 18 206 -26 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 10 207 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 14 207 -29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 8 206 -7 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 4 207 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 11 206 -23 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 1 206 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 3 206 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 2 207 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 4 206 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 4 209 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 13 206 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 16 206 -22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 9 207 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 15 206 -36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 18 206 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 16 208 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 11 206 -27 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 run setblock 9 213 -6 minecraft:fern keep
execute if score #zs room matches 7 run setblock 10 213 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 11 213 -11 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 11 212 -2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 213 -12 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 12 213 -11 minecraft:fern keep
execute if score #zs room matches 7 run setblock 12 212 -2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 213 -27 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 213 -26 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 13 212 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock 14 213 -27 minecraft:fern keep
execute if score #zs room matches 7 run setblock 14 213 -26 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 15 213 -27 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 16 206 -13 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned 15 206 -9 run function rlk:room/prop/sf_tree
return 8
