# 구역 건설 (levelup11_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 7 200 -1 9 200 0 minecraft:packed_mud
execute if score #zs room matches 3 run fill 11 200 -4 12 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 204 -10 0 207 -6 minecraft:stone
execute if score #zs room matches 3 run fill 0 206 -2 0 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 208 -10 0 210 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 -8 0 210 -8 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 209 -1 19 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 -17 19 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 -13 19 204 -9 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 16 209 -20 19 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 12 207 -20 17 209 -20 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 6 204 -20 9 206 -20 minecraft:stone
execute if score #zs room matches 4 run fill 0 210 5 0 210 6 minecraft:stone
execute if score #zs room matches 4 run fill 0 209 4 0 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 206 6 0 206 11 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 11 19 210 11 minecraft:jungle_log
execute if score #zs room matches 4 run fill 19 210 13 19 210 13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 209 14 19 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 204 13 19 207 18 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 6 202 19 11 205 19 minecraft:mud_bricks
execute if score #zs room matches 4 run fill 0 209 19 3 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 202 19 18 202 19 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 6 201 -19 6 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -18 5 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -18 13 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 -17 4 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -17 14 201 -13 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -12 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -9 4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -8 2 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -6 1 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -6 9 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -5 8 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 7 18 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 9 14 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 11 18 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -19 11 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -19 11 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -18 6 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 6 202 -18 6 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 5 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -17 5 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -17 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 -17 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 9 18 201 10 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 9 18 202 10 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -17 11 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill 7 203 -17 11 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 4 205 7 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 3 206 6 4 206 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -18 18 207 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 18 208 -18 18 208 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -19 18 207 -19 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 -19 18 208 -19 minecraft:podzol
execute if score #zs room matches 4 positioned 3 201 2 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 14 201 -5 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 4 positioned 16 201 -4 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 4 positioned 16 201 -8 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 4 positioned 11 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 8 201 8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 3 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 13 201 1 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 13 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 7 201 12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 15 201 13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 12 202 -19 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 1 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 5 202 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 10 201 12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 4 202 -9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 12 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 8 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 1 201 -8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 4 positioned 11 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 14 202 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 18 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 5 202 -9 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 positioned 4 202 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 4 positioned 14 201 0 run function rlk:room/prop/sf_moss
execute if score #zs room matches 4 run setblock 3 207 6 minecraft:fern keep
execute if score #zs room matches 4 run setblock 4 207 7 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -19 minecraft:fern keep
execute if score #zs room matches 4 run setblock 18 209 -18 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 209 -16 minecraft:fern keep
execute if score #zs room matches 4 run setblock 18 209 -15 minecraft:fern keep
execute if score #zs room matches 4 run setblock 18 209 -14 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 5 positioned 7 201 5 run function rlk:room/prop/sf_tree
return 5
