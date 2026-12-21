# 구역 건설 (levelup3_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 3 200 9 7 200 10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 200 8 1 200 9 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -19 200 4 -18 200 6 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -11 200 8 -9 200 9 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -5 200 1 -1 200 3 minecraft:packed_mud
execute if score #zs room matches 3 run fill 3 200 13 4 200 15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 208 11 -20 210 16 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 201 17 -20 210 17 minecraft:jungle_log
execute if score #zs room matches 3 run fill -20 210 12 -20 210 14 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 210 0 -8 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 201 0 -12 201 0 minecraft:stone
execute if score #zs room matches 3 run fill -17 205 0 -17 208 0 minecraft:stone
execute if score #zs room matches 3 run fill -10 208 19 -5 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -3 209 19 -1 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -7 209 19 -5 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 207 19 -9 210 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 208 0 19 210 3 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 19 202 11 19 204 16 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 12 19 203 12 minecraft:stone
execute if score #zs room matches 3 run fill 19 210 10 19 210 10 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 6 206 0 9 206 0 minecraft:stone
execute if score #zs room matches 3 run fill 2 209 0 5 210 0 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 201 0 10 210 0 minecraft:jungle_log
execute if score #zs room matches 3 run fill 5 209 0 7 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 203 0 1 206 0 minecraft:stone
execute if score #zs room matches 3 run fill 1 209 0 4 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 11 209 19 16 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 202 19 12 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 17 204 19 19 207 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 205 19 2 207 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 13 201 19 13 210 19 minecraft:jungle_log
execute if score #zs room matches 3 run fill 15 201 19 16 201 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 1 -16 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 1 -9 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 1 1 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 1 12 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 3 2 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 3 10 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 4 1 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 4 3 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 4 9 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 4 11 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 5 -9 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 5 4 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 10 17 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 11 18 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 12 -6 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 15 -13 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 15 11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 17 -11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 18 12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 18 18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 1 -11 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 1 -11 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 1 10 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 1 10 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 3 -11 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 3 -11 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 3 9 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 3 9 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 4 8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 4 8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 12 17 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 12 17 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 13 18 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 13 18 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 15 -8 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 15 -8 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 15 13 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 15 13 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 18 13 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 18 13 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 4 14 205 4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 13 206 4 14 206 4 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 17 5 205 18 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 206 17 5 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 18 6 205 18 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 6 206 18 6 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 3 14 205 3 minecraft:stone
execute if score #zs room matches 4 run fill 13 206 3 14 206 3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 17 2 205 18 minecraft:stone
execute if score #zs room matches 4 run fill 2 206 17 2 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 17 6 205 17 minecraft:stone
execute if score #zs room matches 4 run fill 6 206 17 6 206 17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 3 -9 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -9 208 3 -9 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 4 -10 207 4 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -10 208 4 -10 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 3 -10 207 3 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 3 -10 208 3 minecraft:podzol
execute if score #zs room matches 4 positioned -6 201 5 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned -1 201 1 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 4 positioned 9 203 1 run function rlk:room/prop/sf_bush
execute if score #zs room matches 4 positioned 16 201 8 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 11 202 14 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 4 positioned -6 201 9 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 5 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 18 202 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 10 202 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 16 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -9 201 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -3 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 13 201 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 7 203 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -4 201 11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 3 201 16 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 2 202 4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 12 202 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -17 202 2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned -3 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 10 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned -16 201 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -15 201 12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 10 202 5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 15 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned -12 201 8 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 0 201 9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 run setblock -10 209 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 209 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 3 minecraft:fern keep
execute if score #zs room matches 4 run setblock 2 207 17 minecraft:fern keep
execute if score #zs room matches 4 run setblock 2 207 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 207 17 minecraft:fern keep
execute if score #zs room matches 4 run setblock 4 207 17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 207 17 minecraft:fern keep
execute if score #zs room matches 4 run setblock 5 207 18 minecraft:fern keep
execute if score #zs room matches 4 run setblock 6 207 18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 13 207 4 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 14 207 3 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 14 207 4 minecraft:fern keep
return 5
