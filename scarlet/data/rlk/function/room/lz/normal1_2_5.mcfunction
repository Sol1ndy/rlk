# 구역 건설 (normal1_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 39 18 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 3 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 17 200 26 18 200 29 minecraft:packed_mud
execute if score #zs room matches 4 run fill -5 200 15 -2 200 17 minecraft:packed_mud
execute if score #zs room matches 4 run fill 15 200 33 17 200 34 minecraft:packed_mud
execute if score #zs room matches 4 run fill -9 200 1 -7 200 4 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 200 22 12 200 23 minecraft:packed_mud
execute if score #zs room matches 4 run fill -20 201 8 -20 210 8 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 209 3 -20 210 7 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -20 208 9 -20 208 9 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -20 209 1 -20 210 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 201 0 -20 210 0 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 210 0 -17 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 210 0 -7 210 0 minecraft:stone
execute if score #zs room matches 4 run fill -14 209 0 -12 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -14 205 19 -11 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -2 205 19 -1 208 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -13 205 19 -8 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -5 201 19 -1 201 19 minecraft:stone
execute if score #zs room matches 4 run fill -7 209 19 -4 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 14 19 210 14 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 210 9 19 210 14 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 19 210 13 19 210 13 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 206 13 19 209 18 minecraft:stone
execute if score #zs room matches 4 run fill 15 210 0 15 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 17 208 0 18 209 0 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 6 209 0 7 210 0 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 0 203 27 0 205 28 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 30 0 210 35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 208 23 0 208 25 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 209 35 0 210 35 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 201 22 0 210 22 minecraft:jungle_log
execute if score #zs room matches 4 run fill 0 209 20 0 210 23 minecraft:stone
execute if score #zs room matches 4 run fill 19 210 36 19 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 205 31 19 208 33 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 19 201 35 19 210 35 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 201 22 19 210 22 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 202 24 19 202 24 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 209 29 19 210 29 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 201 39 15 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 3 201 39 3 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill 5 210 39 10 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 209 39 4 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 11 206 39 12 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 2 205 39 3 206 39 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -12 201 3 -10 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 4 3 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 5 -8 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 5 0 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 7 -8 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 1 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 8 5 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 9 -12 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 9 -1 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 9 2 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 9 4 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 10 -3 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 10 -1 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 13 -11 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 13 -4 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 13 -1 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 15 11 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 16 10 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 17 1 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 17 9 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 17 15 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 18 2 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 18 8 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 18 12 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 18 16 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 19 7 201 19 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 19 11 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 19 17 201 21 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 20 6 201 20 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 25 5 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 7 -9 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 7 -9 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 9 -10 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 9 -10 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 9 -8 201 13 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 9 -8 202 13 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 10 -5 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 10 -5 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 10 4 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 10 4 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 11 2 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 11 2 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 12 1 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 12 1 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 12 4 201 14 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 12 4 202 14 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 13 -10 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -10 202 13 -10 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill -7 201 13 -6 201 13 minecraft:dirt
execute if score #zs room matches 5 run fill -7 202 13 -6 202 13 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 15 5 201 15 minecraft:dirt
execute if score #zs room matches 5 run fill 5 202 15 5 202 15 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 16 2 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 2 202 16 2 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 16 9 201 16 minecraft:dirt
execute if score #zs room matches 5 run fill 6 202 16 9 202 16 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 17 3 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 3 202 17 3 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 7 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 5 run fill 7 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 26 4 201 26 minecraft:dirt
execute if score #zs room matches 5 run fill 4 202 26 4 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 4 -12 201 4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -12 202 4 -12 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill -10 201 4 -10 201 4 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -10 202 4 -10 202 4 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 26 3 201 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 26 5 201 26 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 5 202 26 5 202 26 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 12 3 202 16 minecraft:dirt
execute if score #zs room matches 5 run fill 3 203 12 3 203 16 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 13 2 202 15 minecraft:dirt
execute if score #zs room matches 5 run fill 2 203 13 2 203 15 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 15 4 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 15 4 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 16 5 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 5 203 16 5 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 17 6 202 17 minecraft:dirt
execute if score #zs room matches 5 run fill 6 203 17 6 203 17 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 27 4 202 27 minecraft:dirt
execute if score #zs room matches 5 run fill 4 203 27 4 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 5 -10 202 5 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -16 203 5 -10 203 5 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 6 -10 202 7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -15 203 6 -10 203 7 minecraft:podzol
execute if score #zs room matches 5 run fill -15 201 8 -13 202 8 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -15 203 8 -13 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 27 3 202 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 203 27 3 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill 5 201 27 5 202 27 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 5 203 27 5 203 27 minecraft:podzol
execute if score #zs room matches 5 run fill -16 201 6 -16 202 8 minecraft:stone
execute if score #zs room matches 5 run fill -16 203 6 -16 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill -12 201 8 -10 202 8 minecraft:stone
execute if score #zs room matches 5 run fill -12 203 8 -10 203 8 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 28 9 203 29 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 6 204 28 9 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 30 5 203 33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 204 30 5 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 9 201 30 9 203 33 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 9 204 30 9 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 28 5 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 3 204 28 5 204 29 minecraft:podzol
execute if score #zs room matches 5 run fill 6 201 30 8 203 33 minecraft:stone
execute if score #zs room matches 5 run fill 6 204 30 8 204 33 minecraft:podzol
execute if score #zs room matches 5 run fill 16 201 38 18 206 38 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 16 207 38 18 207 38 minecraft:podzol
execute if score #zs room matches 5 run fill -19 201 7 -19 207 11 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -19 208 7 -19 208 11 minecraft:podzol
execute if score #zs room matches 5 run fill 3 201 7 3 207 9 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 3 208 7 3 208 9 minecraft:podzol
execute if score #zs room matches 5 run fill 4 201 8 4 207 8 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 4 208 8 4 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 34 12 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 12 208 34 12 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 11 201 35 11 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 11 208 35 11 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 13 201 35 13 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill 13 208 35 13 208 35 minecraft:podzol
execute if score #zs room matches 5 run fill 2 201 8 2 207 8 minecraft:stone
execute if score #zs room matches 5 run fill 2 208 8 2 208 8 minecraft:podzol
execute if score #zs room matches 5 run fill 12 201 36 12 207 36 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 36 12 208 36 minecraft:podzol
execute if score #zs room matches 5 positioned 5 205 30 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 6 201 27 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 5 positioned 16 201 33 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned -14 201 15 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 15 201 24 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 12 201 15 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 5 positioned 1 203 12 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned 6 201 24 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 5 positioned 12 201 24 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 4 201 23 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 13 201 30 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned 9 201 20 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned 1 202 5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 5 positioned 16 201 4 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 5 positioned -1 202 9 run function rlk:room/prop/sf_bush
execute if score #zs room matches 5 positioned -12 201 17 run function rlk:room/prop/sf_rock
execute if score #zs room matches 5 positioned 18 201 9 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 5 positioned -1 201 3 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -15 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -8 203 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 17 201 5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 8 203 16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 2 204 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -13 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 11 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 3 201 23 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -12 202 10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -12 202 13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -14 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned -6 202 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 5 201 34 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned -14 201 11 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned 8 201 21 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 16 201 11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 15 201 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 8 205 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 17 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -6 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 positioned 15 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 12 201 31 run function rlk:room/prop/sf_moss
execute if score #zs room matches 5 positioned 2 202 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -13 204 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 5 positioned 6 201 24 run function rlk:room/prop/sf_flower
execute if score #zs room matches 5 run setblock -19 209 7 minecraft:fern keep
execute if score #zs room matches 5 run setblock -19 209 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock -19 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 3 209 9 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 4 209 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 run setblock 11 209 35 minecraft:fern keep
execute if score #zs room matches 5 run setblock 12 209 36 minecraft:fern keep
execute if score #zs room matches 5 run setblock 13 209 35 minecraft:fern keep
execute if score #zs room matches 5 run setblock 16 208 38 minecraft:fern keep
execute if score #zs room matches 5 run setblock 17 208 38 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 positioned -4 201 3 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned 8 201 36 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned 14 201 28 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 6 positioned 16 201 8 run function rlk:room/prop/sf_tree
execute if score #zs room matches 6 positioned -4 201 1 run function rlk:room/prop/sf_fern
return 6
