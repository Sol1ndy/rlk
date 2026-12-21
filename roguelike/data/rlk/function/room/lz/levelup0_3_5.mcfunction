# 구역 건설 (levelup0_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 49 200 -7 52 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 50 200 -10 53 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 207 -9 40 210 -9 minecraft:stone
execute if score #zs room matches 2 run fill 40 209 -15 40 210 -11 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 207 -9 40 207 -5 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 40 209 -6 40 210 -5 minecraft:stone
execute if score #zs room matches 2 run fill 40 202 -17 40 202 -16 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 -8 40 210 -8 minecraft:jungle_log
execute if score #zs room matches 2 run fill 59 208 -13 59 210 -9 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 210 -12 59 210 -8 minecraft:stone
execute if score #zs room matches 2 run fill 59 209 -4 59 210 -2 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 -20 59 210 -19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 -18 59 210 -15 minecraft:stone
execute if score #zs room matches 2 run fill 59 210 -18 59 210 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 45 201 -20 45 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 54 201 -20 54 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 41 209 -20 44 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 207 -1 55 207 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 47 210 -1 49 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 209 -1 51 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 56 201 -19 58 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -18 55 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -17 56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 -15 54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -14 55 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -7 56 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -6 58 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -17 58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -17 58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -16 56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 -16 56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -14 56 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -14 56 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -13 58 202 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 -13 58 203 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 -17 54 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 53 208 -17 54 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 48 201 -16 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 2 positioned 56 203 -13 run function rlk:room/prop/sf_log_z
execute if score #zs room matches 2 positioned 46 201 -17 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 50 201 -19 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 56 203 -16 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 52 201 -6 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 54 201 -5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 52 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 52 201 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 45 201 -10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 44 201 -13 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 41 201 -16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 54 201 -10 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 53 209 -16 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 54 209 -17 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 54 209 -16 minecraft:fern keep
return 3
