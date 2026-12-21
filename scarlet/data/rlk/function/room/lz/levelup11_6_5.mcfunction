# 구역 건설 (levelup11_6, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 55 200 5 57 200 7 minecraft:packed_mud
execute if score #zs room matches 2 run fill 40 209 14 40 210 18 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 1 40 210 3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 205 3 40 208 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 209 5 40 209 10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 206 13 40 207 17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 40 209 6 40 210 9 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 208 3 59 209 6 minecraft:mud_bricks
execute if score #zs room matches 2 run fill 59 210 14 59 210 16 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 2 59 210 3 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 7 59 210 12 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 210 0 50 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 201 0 48 210 0 minecraft:jungle_log
execute if score #zs room matches 2 run fill 44 209 0 48 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 205 0 52 206 0 minecraft:stone
execute if score #zs room matches 2 run fill 57 201 0 58 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 48 210 0 48 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 206 19 46 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 44 209 19 46 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 55 201 19 57 203 19 minecraft:stone
execute if score #zs room matches 2 run fill 44 210 19 47 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 45 201 1 45 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 1 51 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 2 44 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 2 52 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 5 51 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 1 47 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 46 202 1 47 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 1 50 201 1 minecraft:dirt
execute if score #zs room matches 2 run fill 49 202 1 50 202 1 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 2 46 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 45 202 2 46 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 2 51 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 50 202 2 51 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 3 45 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 45 202 3 45 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 3 51 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 51 202 3 51 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 4 50 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 46 202 4 50 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 1 48 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 48 203 1 48 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 2 47 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 47 203 2 47 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 2 49 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 49 203 2 49 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 3 46 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 46 203 3 46 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 3 50 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill 50 203 3 50 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 2 58 205 4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 58 206 2 58 206 4 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 1 58 205 1 minecraft:stone
execute if score #zs room matches 2 run fill 58 206 1 58 206 1 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 5 run function rlk:room/prop/sf_rock
execute if score #zs room matches 2 positioned 43 201 16 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned 41 201 17 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 52 201 5 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 41 201 8 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 55 201 17 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 51 201 13 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned 54 201 9 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 46 201 15 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned 50 201 14 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned 50 201 18 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 run setblock 58 207 1 minecraft:fern keep
execute if score #zs room matches 2 run setblock 58 207 2 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 58 207 4 minecraft:jungle_leaves[persistent=true] keep
return 3
