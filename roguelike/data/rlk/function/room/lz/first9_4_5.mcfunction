# 구역 건설 (first9_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 -40 18 209 -40 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 -1 19 209 -1 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -20 38 209 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -1 38 209 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -2 200 -8 0 200 -7 minecraft:packed_mud
execute if score #zs room matches 5 run fill 24 200 -16 26 200 -14 minecraft:packed_mud
execute if score #zs room matches 5 run fill -15 200 -10 -14 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -18 200 -5 -17 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 -14 13 200 -13 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -16 200 -9 -13 200 -6 minecraft:moss_block
execute if score #zs room matches 5 run fill -19 200 -15 -17 200 -13 minecraft:packed_mud
execute if score #zs room matches 5 run fill 6 200 -36 8 200 -33 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 8 200 -14 10 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill 7 200 -16 11 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -12 27 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -20 209 -2 -20 210 -1 minecraft:stone
execute if score #zs room matches 6 run fill -20 201 -13 -20 210 -13 minecraft:jungle_log
execute if score #zs room matches 6 run fill -20 201 -11 -20 210 -11 minecraft:jungle_log
execute if score #zs room matches 6 run fill -20 210 -8 -20 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -5 204 -20 -3 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill -11 203 -20 -6 204 -20 minecraft:mud_bricks
execute if score #zs room matches 6 run fill -18 210 -1 -16 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill -20 205 -1 -18 206 -1 minecraft:stone
execute if score #zs room matches 6 run fill -8 209 -1 -5 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -4 210 -1 -4 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -12 210 -1 -7 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 209 -31 0 210 -26 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 0 210 -23 0 210 -22 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 19 202 -40 19 202 -40 minecraft:stone
execute if score #zs room matches 6 run fill 19 210 -27 19 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 19 201 -39 19 204 -38 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 16 204 -40 16 206 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 14 209 -40 19 210 -40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 14 208 -1 19 208 -1 minecraft:stone
execute if score #zs room matches 6 run fill 2 201 -1 6 201 -1 minecraft:stone
execute if score #zs room matches 6 run fill 5 201 -1 8 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 10 204 -1 15 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 11 209 -1 15 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 210 -5 39 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 39 201 -10 39 210 -10 minecraft:jungle_log
execute if score #zs room matches 6 run fill 39 201 -17 39 210 -17 minecraft:jungle_log
execute if score #zs room matches 6 run fill 39 206 -19 39 207 -17 minecraft:stone
execute if score #zs room matches 6 run fill 27 210 -20 30 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 26 210 -20 30 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 6 run fill 26 209 -20 26 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 29 209 -1 31 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 32 210 -1 35 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 25 202 -1 29 205 -1 minecraft:mud_bricks
execute if score #zs room matches 6 run fill 22 201 -1 22 210 -1 minecraft:jungle_log
execute if score #zs room matches 6 run fill 28 210 -1 33 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 29 210 -1 33 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 6 run fill 0 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 6 run fill 2 201 -30 4 201 -18 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -29 1 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 5 201 -29 6 201 -19 minecraft:podzol
execute if score #zs room matches 6 run fill 7 201 -28 7 201 -20 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -27 8 201 -21 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -25 9 201 -23 minecraft:podzol
execute if score #zs room matches 6 run fill 0 201 -20 0 201 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -5 201 -19 -5 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -19 38 201 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -2 201 -16 -2 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -3 201 -15 -3 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -15 21 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -14 -4 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -14 16 201 -14 minecraft:podzol
execute if score #zs room matches 6 run fill 22 201 -14 22 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 18 201 -13 18 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 20 201 -13 21 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 23 201 -13 23 201 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -12 19 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -6 5 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 16 201 -6 17 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -6 34 201 -6 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -5 2 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -5 8 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 17 201 -5 17 201 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 1 201 -4 1 201 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 9 201 -4 9 201 -4 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -19 -2 201 -17 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -19 -2 202 -17 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -16 -3 201 -16 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -16 -3 202 -16 minecraft:podzol
execute if score #zs room matches 6 run fill -4 201 -15 -4 201 -15 minecraft:dirt
execute if score #zs room matches 6 run fill -4 202 -15 -4 202 -15 minecraft:podzol
execute if score #zs room matches 6 run fill 19 201 -13 19 201 -13 minecraft:dirt
execute if score #zs room matches 6 run fill 19 202 -13 19 202 -13 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -7 33 201 -7 minecraft:dirt
execute if score #zs room matches 6 run fill 33 202 -7 33 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -5 5 201 -5 minecraft:dirt
execute if score #zs room matches 6 run fill 3 202 -5 5 202 -5 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -4 3 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 -4 3 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -4 8 201 -4 minecraft:dirt
execute if score #zs room matches 6 run fill 6 202 -4 8 202 -4 minecraft:podzol
execute if score #zs room matches 6 run fill 2 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 2 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 8 201 -3 8 201 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 8 202 -3 8 202 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -7 32 201 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 202 -7 32 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -7 34 201 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 34 202 -7 34 202 -7 minecraft:podzol
execute if score #zs room matches 6 run fill 33 201 -8 33 202 -8 minecraft:dirt
execute if score #zs room matches 6 run fill 33 203 -8 33 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 4 201 -4 5 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 4 203 -4 5 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 3 201 -3 3 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 3 203 -3 3 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 6 201 -3 7 202 -2 minecraft:dirt
execute if score #zs room matches 6 run fill 6 203 -3 7 203 -2 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -8 32 202 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 32 203 -8 32 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 34 201 -8 34 202 -8 minecraft:mossy_cobblestone
execute if score #zs room matches 6 run fill 34 203 -8 34 203 -8 minecraft:podzol
execute if score #zs room matches 6 run fill 32 201 -15 38 203 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 32 204 -15 38 204 -13 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 -10 32 203 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 32 204 -10 32 204 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 36 201 -10 38 203 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 36 204 -10 38 204 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 32 201 -12 38 203 -11 minecraft:stone
execute if score #zs room matches 7 run fill 32 204 -12 38 204 -11 minecraft:podzol
execute if score #zs room matches 7 run fill 33 201 -10 35 203 -9 minecraft:stone
execute if score #zs room matches 7 run fill 33 204 -10 35 204 -9 minecraft:podzol
execute if score #zs room matches 7 run fill -5 201 -4 -1 205 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -5 206 -4 -1 206 -2 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 -7 -8 206 -6 minecraft:stone
execute if score #zs room matches 7 run fill -9 207 -7 -8 207 -6 minecraft:podzol
execute if score #zs room matches 7 run fill -10 201 -6 -10 206 -5 minecraft:stone
execute if score #zs room matches 7 run fill -10 207 -6 -10 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill -9 201 -5 -9 206 -5 minecraft:stone
execute if score #zs room matches 7 run fill -9 207 -5 -9 207 -5 minecraft:podzol
execute if score #zs room matches 7 run fill 18 201 -26 18 207 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 18 208 -26 18 208 -25 minecraft:podzol
execute if score #zs room matches 7 run fill -11 201 -10 -10 207 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill -11 208 -10 -10 208 -9 minecraft:podzol
execute if score #zs room matches 7 run fill 9 201 -3 13 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 7 run fill 9 208 -3 13 208 -2 minecraft:podzol
execute if score #zs room matches 7 run fill 16 201 -28 18 207 -27 minecraft:stone
execute if score #zs room matches 7 run fill 16 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 7 run fill 16 201 -26 17 207 -25 minecraft:stone
execute if score #zs room matches 7 run fill 16 208 -26 17 208 -25 minecraft:podzol
execute if score #zs room matches 7 positioned 1 202 -26 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 16 201 -4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned 0 201 -13 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned 12 201 -31 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 7 positioned 6 202 -26 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 7 positioned -14 201 -6 run function rlk:room/prop/sf_bush
execute if score #zs room matches 7 positioned 31 201 -19 run function rlk:room/prop/sf_rock
execute if score #zs room matches 7 positioned 33 201 -4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 7 positioned 9 201 -30 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 7 positioned 11 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 32 203 -7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 28 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 10 201 -23 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -6 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 24 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 14 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 5 202 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 13 201 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 17 202 -6 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 17 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 4 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 21 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -14 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 18 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned -16 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 18 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 17 201 -30 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -12 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 28 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 24 201 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 9 201 -36 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -7 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 11 201 -36 run function rlk:room/prop/p_litter
execute if score #zs room matches 7 positioned 1 201 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 28 201 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 10 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 10 201 -32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -1 201 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 1 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 17 202 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned -6 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned -3 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 14 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 11 201 -33 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 15 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 7 201 -30 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 1 202 -20 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 34 205 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 positioned 6 203 -4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 7 positioned 8 201 -28 run function rlk:room/prop/sf_flower
execute if score #zs room matches 7 positioned 25 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 7 run setblock -11 209 -9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -10 209 -10 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -9 208 -6 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -8 208 -7 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 207 -4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 207 -3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -5 207 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock -4 207 -4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -4 207 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock -3 207 -3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock -3 207 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock -1 207 -4 minecraft:fern keep
execute if score #zs room matches 7 run setblock 9 209 -3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 10 209 -3 minecraft:fern keep
execute if score #zs room matches 7 run setblock 11 209 -3 minecraft:fern keep
execute if score #zs room matches 7 run setblock 11 209 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock 12 209 -2 minecraft:fern keep
execute if score #zs room matches 7 run setblock 13 209 -3 minecraft:fern keep
execute if score #zs room matches 7 run setblock 16 209 -27 minecraft:fern keep
execute if score #zs room matches 7 run setblock 16 209 -26 minecraft:fern keep
execute if score #zs room matches 7 run setblock 16 209 -25 minecraft:fern keep
execute if score #zs room matches 7 run setblock 17 209 -28 minecraft:fern keep
execute if score #zs room matches 7 run setblock 17 209 -26 minecraft:fern keep
execute if score #zs room matches 7 run setblock 18 209 -28 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 18 209 -27 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 8 positioned 10 201 -37 run function rlk:room/prop/sf_tree
execute if score #zs room matches 8 positioned 7 202 -24 run function rlk:room/prop/sf_tree
return 8
