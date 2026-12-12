# 구역 건설 (normal5_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -19 200 31 -18 200 34 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -14 200 4 -12 200 7 minecraft:moss_block
execute if score #zs room matches 3 run fill -9 200 5 -6 200 6 minecraft:packed_mud
execute if score #zs room matches 3 run fill -9 200 13 -8 200 16 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 200 32 -16 200 34 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 210 1 -20 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 207 3 -20 207 5 minecraft:stone
execute if score #zs room matches 3 run fill -20 206 7 -20 208 8 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -1 210 14 -1 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 204 0 -1 205 2 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -1 204 5 -1 206 7 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -1 209 0 -1 210 4 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 201 1 -1 210 1 minecraft:jungle_log
execute if score #zs room matches 3 run fill -1 210 12 -1 210 16 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 201 0 -12 210 0 minecraft:jungle_log
execute if score #zs room matches 3 run fill -14 210 0 -14 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -11 201 0 -10 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -7 201 0 -7 210 0 minecraft:jungle_log
execute if score #zs room matches 3 run fill -20 209 20 -20 210 20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 205 25 -20 208 27 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -20 208 20 -20 210 22 minecraft:stone
execute if score #zs room matches 4 run fill -20 207 34 -20 207 35 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 207 35 -20 208 39 minecraft:stone
execute if score #zs room matches 4 run fill -1 209 30 -1 210 33 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 20 -1 210 24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 33 -1 210 36 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 201 28 -1 210 28 minecraft:jungle_log
execute if score #zs room matches 4 run fill -1 201 27 -1 210 27 minecraft:jungle_log
execute if score #zs room matches 4 run fill -1 201 23 -1 210 23 minecraft:jungle_log
execute if score #zs room matches 4 run fill -19 201 39 -19 210 39 minecraft:jungle_log
execute if score #zs room matches 4 run fill -5 207 39 -4 210 39 minecraft:stone
execute if score #zs room matches 4 run fill -17 209 39 -13 210 39 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -5 209 39 -3 210 39 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -5 201 13 -2 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 15 -13 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 16 -15 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 24 -16 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 26 -18 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 28 -11 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 29 -14 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 29 -9 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 30 -12 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 30 -8 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 31 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 32 -3 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 33 -2 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 36 -10 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 37 -11 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 38 -13 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -16 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 16 -16 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 30 -11 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 30 -11 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 31 -10 201 35 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 31 -10 202 35 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -9 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 32 -9 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 34 -4 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 34 -4 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 35 -3 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 35 -3 202 38 minecraft:podzol
execute if score #zs room matches 4 positioned -12 201 14 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -8 201 9 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned -13 201 30 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 4 positioned -17 201 11 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned -17 201 7 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned -9 201 26 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -2 201 26 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 4 positioned -4 202 16 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -15 201 26 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 4 positioned -19 201 33 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned -3 201 1 run function rlk:room/prop/sf_rock
execute if score #zs room matches 4 positioned -4 203 35 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -4 202 22 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -3 201 25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -12 201 22 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -17 203 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -13 201 36 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -18 201 38 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -7 201 29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -12 201 6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -8 202 32 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -3 201 7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -19 201 3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -11 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -9 202 31 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -18 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -6 202 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -3 202 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -16 203 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -10 203 32 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -13 202 29 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -4 203 37 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -10 201 13 run function rlk:room/prop/sf_tree
execute if score #zs room matches 5 positioned -14 201 7 run function rlk:room/prop/sf_tree
return 5
