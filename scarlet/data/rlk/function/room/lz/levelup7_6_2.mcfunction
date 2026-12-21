# 구역 건설 (levelup7_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 48 200 45 49 200 48 minecraft:moss_block
execute if score #zs room matches 2 run fill 43 200 55 47 200 56 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 201 52 40 201 57 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 209 48 40 210 52 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 56 40 210 56 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 201 43 40 210 43 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 201 48 40 202 48 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 201 40 40 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill 59 201 40 59 201 44 minecraft:stone
execute if score #zs room matches 2 run fill 59 208 44 59 210 46 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 210 46 59 210 50 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 51 203 40 53 203 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 46 205 40 47 206 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 56 201 40 56 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill 48 201 40 53 201 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 54 201 40 56 201 40 minecraft:stone
execute if score #zs room matches 2 run fill 46 202 59 48 202 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 55 210 59 57 210 59 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 201 59 45 210 59 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:dirt
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:podzol
execute if score #zs room matches 2 positioned 45 201 41 run function rlk:room/prop/f_rock_b
execute if score #zs room matches 2 positioned 48 201 44 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned 45 201 58 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned 46 201 57 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 42 201 43 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 41 201 48 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 45 201 54 run function rlk:room/prop/f_grass
return 3
