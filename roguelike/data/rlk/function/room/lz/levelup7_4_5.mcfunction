# 구역 건설 (levelup7_4, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 51 25 200 54 minecraft:moss_block
execute if score #zs room matches 2 run fill 33 200 48 35 200 51 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 207 51 20 209 55 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 20 210 51 20 210 51 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 51 20 210 51 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 206 54 20 209 58 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 203 54 39 206 57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 203 45 39 203 47 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 210 55 39 210 57 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 205 40 39 205 44 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 40 20 210 40 minecraft:jungle_log
execute if score #zs room matches 2 run fill 29 210 40 32 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 28 209 40 30 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 209 40 28 210 40 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 34 210 40 36 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 208 40 38 210 40 minecraft:stone
execute if score #zs room matches 2 run fill 26 209 59 29 210 59 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 207 59 36 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 32 206 59 37 208 59 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 23 206 59 26 208 59 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 23 201 42 23 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 43 22 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 46 25 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 47 21 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 43 21 206 43 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 21 207 43 21 207 43 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 44 21 206 46 minecraft:stone
execute if score #zs room matches 2 run fill 21 207 44 21 207 46 minecraft:podzol
execute if score #zs room matches 2 run fill 20 186 51 25 199 57 minecraft:stone
execute if score #zs room matches 3 run fill 21 186 52 24 186 56 minecraft:dirt
execute if score #zs room matches 3 run fill 21 187 52 24 188 56 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 3 run fill 21 189 52 24 201 56 minecraft:air
execute if score #zs room matches 3 positioned 21 202 49 run function rlk:room/prop/sf_log_x
execute if score #zs room matches 3 positioned 21 202 49 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned 28 201 49 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 31 201 55 run function rlk:room/prop/sf_flower
execute if score #zs room matches 3 positioned 25 202 47 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 23 202 48 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 28 201 58 run function rlk:room/prop/sf_moss
execute if score #zs room matches 3 positioned 26 201 44 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 34 201 58 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 positioned 25 201 52 run function rlk:room/prop/sf_fern
execute if score #zs room matches 3 run setblock 21 208 44 minecraft:fern keep
execute if score #zs room matches 3 run setblock 21 208 45 minecraft:fern keep
execute if score #zs room matches 4 positioned 29 201 56 run function rlk:room/prop/sf_tree
return 4
