# 구역 건설 (levelup0_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 24 200 -9 28 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 208 -13 20 208 -10 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -20 20 204 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 206 -7 20 206 -5 minecraft:stone
execute if score #zs room matches 2 run fill 39 210 -12 39 210 -7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -13 39 210 -11 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 201 -15 39 202 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 28 210 -20 32 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 210 -20 31 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 209 -20 23 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 203 -20 24 205 -20 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 -20 23 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 210 -1 25 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 210 -1 26 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 210 -1 33 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 28 209 -1 33 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -19 33 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 2 positioned 26 202 -15 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 28 202 -19 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 2 positioned 35 201 -11 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 22 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 32 201 -10 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 26 202 -17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 22 201 -12 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 29 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 37 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 34 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 24 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 35 201 -5 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 25 201 -12 run function rlk:room/prop/sf_flower
return 3
