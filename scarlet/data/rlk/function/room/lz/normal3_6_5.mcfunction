# 구역 건설 (normal3_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:moss_block
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 33 200 50 34 200 52 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 31 200 46 32 200 48 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 201 47 20 201 47 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 49 20 203 52 minecraft:stone
execute if score #zs room matches 2 run fill 20 209 41 20 210 44 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 46 20 210 47 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 45 20 210 45 minecraft:jungle_log
execute if score #zs room matches 2 run fill 20 201 57 20 210 57 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 201 41 39 210 41 minecraft:jungle_log
execute if score #zs room matches 2 run fill 39 210 48 39 210 51 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 207 53 39 207 53 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 32 210 40 33 210 40 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 31 209 40 36 209 40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 31 202 40 35 205 40 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 38 201 59 38 210 59 minecraft:jungle_log
execute if score #zs room matches 2 run fill 33 201 59 34 201 59 minecraft:stone
execute if score #zs room matches 2 run fill 26 207 59 30 207 59 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 25 206 59 30 208 59 minecraft:stone
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 29 201 56 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 36 201 41 run function rlk:room/prop/sf_ruin_x
execute if score #zs room matches 2 positioned 37 203 57 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 35 201 48 run function rlk:room/prop/sf_mush_brown
execute if score #zs room matches 2 positioned 23 201 43 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 36 203 55 run function rlk:room/prop/sf_mush_s
execute if score #zs room matches 2 positioned 33 203 57 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 23 201 51 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 30 201 52 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 29 201 49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 21 201 42 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 34 201 49 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 28 201 52 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 33 202 55 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 29 201 49 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 22 201 53 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 37 203 58 run function rlk:room/prop/sf_moss
return 3
