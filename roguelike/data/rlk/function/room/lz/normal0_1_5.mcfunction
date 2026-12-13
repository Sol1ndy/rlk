# 구역 건설 (normal0_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 2 200 4 3 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 13 10 200 15 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 6 0 210 7 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 3 0 210 3 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 209 19 0 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 9 0 210 11 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 6 0 201 10 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 0 201 7 0 210 7 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 201 18 19 210 18 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 202 7 19 203 10 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 19 210 7 19 210 9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 10 19 210 13 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 205 5 19 206 5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 210 12 19 210 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 17 210 0 18 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 201 0 15 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill 2 210 0 5 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 210 0 12 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 19 10 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 209 19 4 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 201 19 6 210 19 minecraft:jungle_log
execute if score #zs room matches 2 run fill 16 209 19 19 210 19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 209 19 3 210 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 13 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 9 201 16 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned 13 201 15 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned 5 201 8 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 2 positioned 18 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 15 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 13 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 1 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 4 201 6 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 1 201 10 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 11 201 3 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 5 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 4 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 14 201 4 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 4 201 18 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 3 201 8 run function rlk:room/prop/p_litter
return 3
