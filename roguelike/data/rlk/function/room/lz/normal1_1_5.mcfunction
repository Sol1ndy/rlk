# 구역 건설 (normal1_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -10 8 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 206 -12 0 207 -10 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -7 0 210 -7 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 201 -19 0 210 -19 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 208 -11 0 209 -10 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 0 201 -10 0 203 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 209 -12 19 210 -9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -5 19 210 -5 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 207 -6 19 209 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 209 -3 19 210 -2 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -14 19 201 -11 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -5 19 210 -5 minecraft:jungle_log
execute if score #zs room matches 2 run fill 3 210 -20 7 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 209 -20 15 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 207 -20 15 209 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 5 209 -20 8 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 201 -20 18 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 13 207 -20 13 208 -20 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 16 210 -1 16 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 206 -1 8 207 -1 minecraft:stone
execute if score #zs room matches 2 run fill 13 209 -1 14 210 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 7 204 -1 8 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 13 204 -1 16 204 -1 minecraft:stone
execute if score #zs room matches 2 run fill 14 201 -1 14 210 -1 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -18 14 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -17 13 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -16 12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -19 14 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -19 14 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -18 13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -18 13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 12 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -17 12 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 11 202 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 10 203 -19 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned 15 201 -8 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 7 201 -3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 18 201 -12 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 7 203 -18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 5 202 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 10 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 15 201 -6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 8 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 10 201 -14 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 14 201 -17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 9 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 14 201 -9 run function rlk:room/prop/sf_fern
return 3
