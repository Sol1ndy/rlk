# 구역 건설 (normal27_3, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:moss_block
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 -41 38 209 -41 minecraft:moss_block
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 23 200 -57 26 200 -56 minecraft:packed_mud
execute if score #zs room matches 3 run fill 11 200 -47 15 200 -44 minecraft:moss_block
execute if score #zs room matches 3 run fill 0 201 -58 0 210 -58 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 207 -46 0 207 -45 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 0 201 -59 0 210 -59 minecraft:jungle_log
execute if score #zs room matches 3 run fill 8 210 -60 10 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 14 205 -60 14 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 9 210 -60 11 210 -60 minecraft:mud_bricks
execute if score #zs room matches 3 run fill 5 210 -60 10 210 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 9 201 -41 9 210 -41 minecraft:jungle_log
execute if score #zs room matches 3 run fill 18 210 -41 19 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 8 210 -41 13 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 2 210 -41 2 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 204 -58 39 206 -57 minecraft:stone
execute if score #zs room matches 3 run fill 39 209 -57 39 210 -53 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 39 201 -57 39 202 -57 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 39 201 -53 39 210 -53 minecraft:jungle_log
execute if score #zs room matches 3 run fill 39 209 -42 39 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 209 -60 26 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 28 209 -60 29 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 27 203 -60 29 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 22 210 -60 27 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 23 210 -60 28 210 -60 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 33 201 -60 33 210 -60 minecraft:jungle_log
execute if score #zs room matches 3 run fill 24 201 -41 24 210 -41 minecraft:jungle_log
execute if score #zs room matches 3 run fill 27 201 -41 27 210 -41 minecraft:jungle_log
execute if score #zs room matches 3 run fill 29 209 -41 30 210 -41 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 23 206 -41 28 208 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 29 201 -41 33 203 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 28 201 -41 28 210 -41 minecraft:jungle_log
execute if score #zs room matches 3 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 35 201 -49 35 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -48 34 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 36 201 -48 38 201 -48 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -47 32 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -47 38 201 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -46 31 201 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 16 201 -45 23 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -45 30 201 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -44 29 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 28 201 -42 28 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -47 37 201 -46 minecraft:dirt
execute if score #zs room matches 3 run fill 33 202 -47 37 202 -46 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -46 32 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 32 202 -46 32 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -46 38 201 -45 minecraft:dirt
execute if score #zs room matches 3 run fill 38 202 -46 38 202 -45 minecraft:podzol
execute if score #zs room matches 3 run fill 31 201 -45 31 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 31 202 -45 31 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 30 201 -44 30 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 30 202 -44 30 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 33 201 -45 37 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 33 203 -45 37 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 32 201 -44 32 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 32 203 -44 32 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 38 201 -44 38 202 -42 minecraft:dirt
execute if score #zs room matches 3 run fill 38 203 -44 38 203 -42 minecraft:podzol
execute if score #zs room matches 3 run fill 21 201 -59 21 205 -59 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 21 206 -59 21 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 19 201 -59 20 205 -59 minecraft:stone
execute if score #zs room matches 3 run fill 19 206 -59 20 206 -59 minecraft:podzol
execute if score #zs room matches 3 run fill 29 201 -48 30 206 -47 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 29 207 -48 30 207 -47 minecraft:podzol
execute if score #zs room matches 3 run fill 25 201 -42 27 206 -42 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 25 207 -42 27 207 -42 minecraft:podzol
execute if score #zs room matches 4 run fill 0 186 -60 8 199 -53 minecraft:stone
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -48 minecraft:stone
execute if score #zs room matches 5 run fill 1 186 -59 7 186 -54 minecraft:dirt
execute if score #zs room matches 5 run fill 1 187 -59 7 188 -54 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 5 run fill 1 189 -59 7 201 -54 minecraft:air
execute if score #zs room matches 6 run fill 12 186 -59 14 186 -49 minecraft:dirt
execute if score #zs room matches 6 run fill 12 187 -59 14 188 -49 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 6 run fill 12 189 -59 14 201 -49 minecraft:air
execute if score #zs room matches 6 positioned 30 201 -55 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 22 201 -56 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 9 201 -51 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 6 positioned 35 201 -56 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 26 201 -48 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 6 positioned 30 201 -59 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 6 positioned 1 201 -47 run function rlk:room/prop/sf_rock
execute if score #zs room matches 6 positioned 10 201 -47 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 6 positioned 3 201 -58 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 3 201 -56 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 38 201 -55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 36 201 -54 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 8 201 -42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 26 201 -57 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 30 202 -46 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 25 201 -43 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 11 201 -45 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 26 201 -54 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 11 201 -47 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 5 201 -49 run function rlk:room/prop/sf_flower
execute if score #zs room matches 6 positioned 23 201 -57 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 16 202 -44 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 8 201 -43 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 8 201 -57 run function rlk:room/prop/sf_moss
execute if score #zs room matches 6 positioned 30 202 -45 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 positioned 22 201 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 6 positioned 20 202 -43 run function rlk:room/prop/sf_fern
execute if score #zs room matches 6 run setblock 21 207 -59 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 27 208 -42 minecraft:fern keep
execute if score #zs room matches 6 run setblock 30 208 -48 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 6 run setblock 30 208 -47 minecraft:fern keep
execute if score #zs room matches 7 positioned 4 201 -50 run function rlk:room/prop/sf_tree
execute if score #zs room matches 7 positioned 32 201 -56 run function rlk:room/prop/sf_tree_b
execute if score #zs room matches 7 positioned 4 201 -50 run function rlk:room/prop/sf_fern
return 7
