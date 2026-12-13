# 구역 건설 (first1_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 -10 8 200 -9 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 209 -8 0 210 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 201 -8 0 203 -8 minecraft:stone
execute if score #zs room matches 2 run fill 0 202 -6 0 205 -2 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 0 209 -12 0 210 -9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -19 0 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -15 19 210 -15 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -14 19 210 -14 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 210 -8 19 210 -3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 205 -7 19 206 -6 minecraft:stone
execute if score #zs room matches 2 run fill 10 210 -20 13 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 206 -20 17 207 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 2 210 -20 3 210 -20 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 204 -20 4 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 204 -20 3 205 -20 minecraft:stone
execute if score #zs room matches 2 run fill 3 203 -1 8 203 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 1 209 -1 4 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 210 -1 1 210 -1 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -4 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -3 6 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -3 6 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -3 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 11 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -3 11 203 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 8 203 -4 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 2 positioned 3 201 -8 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 5 201 -12 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned 14 201 -7 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 14 201 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 18 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 18 201 -4 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 18 201 -3 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 11 201 -11 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 2 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 3 201 -15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 18 201 -12 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 9 201 -16 run function rlk:room/prop/sf_flower
return 3
