# 구역 건설 (root3_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -19 200 -5 -16 200 -3 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -8 200 -5 -5 200 -2 minecraft:packed_mud
execute if score #zs room matches 3 run fill 9 200 -13 13 200 -11 minecraft:moss_block
execute if score #zs room matches 3 run fill -15 200 -10 -13 200 -7 minecraft:packed_mud
execute if score #zs room matches 3 run fill -20 209 -11 -20 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -18 -20 210 -14 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 204 -11 -20 207 -9 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -20 201 -4 -20 210 -4 minecraft:jungle_log
execute if score #zs room matches 3 run fill -20 209 -14 -20 210 -9 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -3 210 -20 -2 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 208 -20 -7 210 -20 minecraft:mud_bricks
execute if score #zs room matches 3 run fill -12 201 -20 -12 210 -20 minecraft:jungle_log
execute if score #zs room matches 3 run fill -9 210 -20 -9 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -2 210 -20 -2 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 210 -20 -13 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 208 -1 -17 210 -1 minecraft:mud_bricks
execute if score #zs room matches 4 run fill -19 210 -1 -17 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 205 -1 -9 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 204 -1 -17 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 201 -1 -10 210 -1 minecraft:jungle_log
execute if score #zs room matches 4 run fill -20 210 -1 -18 210 -1 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 201 -20 19 210 -20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 201 -8 19 203 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 19 201 -16 19 210 -16 minecraft:jungle_log
execute if score #zs room matches 4 run fill 8 202 -20 9 204 -20 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 6 201 -20 6 210 -20 minecraft:jungle_log
execute if score #zs room matches 4 run fill 4 210 -20 5 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 13 207 -1 16 208 -1 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 6 210 -1 10 210 -1 minecraft:stone
execute if score #zs room matches 4 run fill 8 206 -1 12 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 1 207 -1 4 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -9 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -19 -1 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -19 9 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -19 18 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -18 8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -18 18 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -17 17 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -16 3 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -16 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -15 12 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -15 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -13 -18 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -19 16 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -19 16 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -18 9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -18 17 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -18 17 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 13 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -17 13 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -16 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 10 202 -16 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 -19 2 206 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 207 -19 2 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 3 206 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 207 -18 3 207 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 3 206 -19 minecraft:stone
execute if score #zs room matches 4 run fill 3 207 -19 3 207 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -16 207 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -17 208 -16 -16 208 -15 minecraft:podzol
execute if score #zs room matches 4 positioned -8 201 -2 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 4 positioned 6 201 -2 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 4 positioned -5 201 -10 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned -5 201 -14 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 11 201 -5 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned -11 202 -19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned -17 201 -9 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -3 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 6 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -19 202 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 10 203 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 1 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -18 201 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 8 201 -4 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 11 202 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 0 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -18 201 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -3 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -16 202 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 5 201 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -10 202 -18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 9 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 18 201 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -6 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 17 203 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -5 201 -13 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 3 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -11 202 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -10 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 16 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 run setblock -16 209 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -16 209 -15 minecraft:fern keep
execute if score #zs room matches 4 run setblock 0 208 -19 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 0 208 -18 minecraft:fern keep
execute if score #zs room matches 4 run setblock 1 208 -19 minecraft:fern keep
execute if score #zs room matches 4 run setblock 2 208 -19 minecraft:fern keep
execute if score #zs room matches 4 run setblock 2 208 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 208 -18 minecraft:fern keep
return 5
