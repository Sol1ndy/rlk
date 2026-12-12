# 구역 건설 (root4_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 -9 27 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 27 200 -8 29 200 -7 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 210 -12 20 210 -10 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 -9 20 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -13 39 202 -10 minecraft:stone
execute if score #zs room matches 2 run fill 39 210 -5 39 210 -3 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -16 39 210 -16 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 208 -20 26 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 37 201 -20 37 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 210 -20 24 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 36 201 -20 38 202 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 32 209 -20 33 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 209 -1 24 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 209 -1 24 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 201 -1 23 201 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 27 210 -1 30 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 210 -1 26 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:stone
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 35 201 -6 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 34 201 -19 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned 36 201 -14 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned 24 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 26 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 23 201 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 27 203 -3 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 27 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 34 202 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 30 203 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 32 201 -14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 28 201 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 36 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 21 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 29 207 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 207 -16 minecraft:fern keep
return 3
