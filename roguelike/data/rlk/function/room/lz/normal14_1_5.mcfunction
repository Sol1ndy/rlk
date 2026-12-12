# 구역 건설 (normal14_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 -11 13 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 12 200 -13 16 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 -15 8 200 -13 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 201 -12 0 210 -12 minecraft:jungle_log
execute if score #zs room matches 2 run fill 0 210 -12 0 210 -12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -7 0 210 -5 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -10 0 204 -6 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 -12 0 210 -8 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -19 0 210 -19 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -17 19 210 -16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -14 19 210 -13 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 19 206 -7 19 207 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 210 -17 19 210 -15 minecraft:stone
execute if score #zs room matches 2 run fill 17 210 -20 18 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 210 -20 14 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 205 -20 5 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 13 210 -20 14 210 -20 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 208 -20 12 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 15 209 -1 18 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill 2 210 -1 7 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -1 3 210 -1 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -4 3 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -3 2 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -3 2 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -7 18 205 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 206 -7 18 206 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -4 18 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 18 206 -4 18 206 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 -19 run function rlk:room/prop/sf_bush
execute if score #zs room matches 2 positioned 14 201 -7 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 11 201 -5 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 12 201 -9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 1 201 -13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 6 201 -11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 8 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 17 201 -6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 11 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 18 201 -15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 18 207 -5 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 207 -2 minecraft:fern keep
return 3
