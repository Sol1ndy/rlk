# 구역 건설 (first8_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 -41 38 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 24 200 -52 28 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 30 200 -52 31 200 -50 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 210 -44 20 210 -42 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 -57 20 210 -52 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 203 -46 20 205 -45 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 -54 20 210 -51 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 -51 39 210 -51 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 201 -52 39 210 -52 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 210 -51 39 210 -48 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 36 204 -60 39 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 209 -60 24 210 -60 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 31 201 -60 34 201 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 25 207 -60 26 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 32 204 -41 33 205 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 -41 21 210 -41 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 201 -41 35 201 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 34 201 -41 34 210 -41 minecraft:jungle_log
execute if score #zs room matches 2 run fill 30 204 -41 33 207 -41 minecraft:stone
execute if score #zs room matches 2 run fill 38 205 -41 39 205 -41 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -59 27 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -56 27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -55 34 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 -55 38 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -54 37 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -59 28 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -59 28 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 -59 38 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 -59 38 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -56 34 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -56 34 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -55 37 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 -55 37 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 -59 36 202 -56 minecraft:dirt
execute if score #zs room matches 2 run fill 35 203 -59 36 203 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -59 29 207 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 29 208 -59 29 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -59 34 207 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 33 208 -59 34 208 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 30 201 -59 32 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill 30 208 -59 32 208 -57 minecraft:podzol
execute if score #zs room matches 2 positioned 29 201 -42 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 23 201 -59 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 34 201 -45 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 27 202 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 30 201 -44 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 28 203 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 32 203 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 38 201 -45 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 37 203 -58 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 23 201 -53 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 34 201 -42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 29 201 -52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 30 201 -49 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 35 203 -55 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 29 201 -48 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 29 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 29 209 -58 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 30 209 -58 minecraft:fern keep
execute if score #zs room matches 2 run setblock 31 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 209 -58 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 31 209 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 32 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 32 209 -58 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 33 209 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 33 209 -57 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 34 209 -59 minecraft:fern keep
execute if score #zs room matches 2 run setblock 34 209 -58 minecraft:fern keep
execute if score #zs room matches 2 run setblock 34 209 -57 minecraft:fern keep
return 3
