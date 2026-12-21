# 구역 건설 (normal13_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -35 3 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 4 200 -32 8 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 6 200 -33 7 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 5 200 -33 6 200 -31 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 209 -37 0 210 -32 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -26 0 210 -21 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 -29 0 210 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 209 -29 0 210 -24 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 -31 0 209 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 210 -30 0 210 -25 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -30 19 210 -27 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -30 19 210 -30 minecraft:jungle_log
execute if score #zs room matches 2 run fill 19 210 -26 19 210 -24 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 201 -40 11 210 -40 minecraft:jungle_log
execute if score #zs room matches 2 run fill 12 204 -40 12 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 11 209 -40 12 210 -40 minecraft:stone
execute if score #zs room matches 2 run fill 2 202 -40 7 202 -40 minecraft:stone
execute if score #zs room matches 2 run fill 16 202 -40 19 202 -40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 9 210 -21 9 210 -21 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 201 -21 16 210 -21 minecraft:jungle_log
execute if score #zs room matches 2 run fill 17 204 -21 18 206 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 205 -21 4 206 -21 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 2 positioned 14 201 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 8 201 -37 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 1 201 -29 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 13 201 -25 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 12 201 -25 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 3 201 -23 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 5 201 -39 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 14 201 -24 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 14 201 -23 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 13 201 -31 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 run setblock 18 209 -31 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -28 minecraft:jungle_leaves[persistent=true] keep
return 3
