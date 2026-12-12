# 구역 건설 (normal5_2, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -6 7 200 -3 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 -10 0 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -7 0 210 -7 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 209 -19 0 210 -18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -20 0 210 -16 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -19 0 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -8 0 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -20 19 210 -15 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -7 19 210 -7 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -9 19 210 -9 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 208 -16 19 210 -11 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -19 19 210 -19 minecraft:jungle_log
execute if score #zs room matches 2 run fill 2 201 -20 2 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 14 208 -20 16 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 9 210 -20 13 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 -20 2 210 -20 minecraft:jungle_log
execute if score #zs room matches 2 run fill 2 209 -20 7 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 209 -20 10 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 9 209 -1 12 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 5 209 -1 7 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 -1 10 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -1 2 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:podzol
execute if score #zs room matches 2 positioned 16 201 -4 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 3 201 -19 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 2 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 18 203 -14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 7 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 2 201 -18 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 11 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 13 201 -2 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 15 201 -18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 16 202 -19 run function rlk:room/prop/sf_fern
return 3
