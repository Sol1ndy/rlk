# 구역 건설 (levelup4_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 49 50 200 52 minecraft:moss_block
execute if score #zs room matches 2 run fill 55 200 42 56 200 45 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 203 45 40 204 48 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 201 54 40 202 56 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 205 43 40 207 47 minecraft:stone
execute if score #zs room matches 2 run fill 59 209 46 59 210 48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 45 59 210 45 minecraft:oak_log
execute if score #zs room matches 2 run fill 56 205 40 58 205 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 50 208 40 52 208 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 47 209 40 52 210 40 minecraft:stone
execute if score #zs room matches 2 run fill 43 201 40 43 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill 43 201 40 47 201 40 minecraft:stone
execute if score #zs room matches 2 run fill 41 205 59 42 206 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 53 204 59 53 206 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 52 205 59 52 205 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 41 201 52 42 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 54 44 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 56 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 55 54 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 55 57 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 58 44 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 58 54 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 54 42 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 54 42 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 55 43 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 55 43 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 50 202 56 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned 49 201 44 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 58 201 47 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 48 202 58 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 57 201 48 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 44 201 48 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 42 201 50 run function rlk:room/prop/f_grass
return 3
