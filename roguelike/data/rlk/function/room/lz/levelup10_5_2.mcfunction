# 구역 건설 (levelup10_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 52 200 7 56 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 50 200 8 54 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 201 1 40 202 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 12 40 209 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 18 40 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 4 59 201 5 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 48 207 0 52 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 202 0 44 205 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 210 0 56 210 0 minecraft:stone
execute if score #zs room matches 2 run fill 49 201 0 49 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 56 201 19 56 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill 47 201 19 47 201 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 51 207 19 51 209 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 43 201 11 43 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 12 45 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 14 44 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 15 42 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 10 42 207 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 42 208 10 42 208 13 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 9 42 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 41 208 9 42 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 10 41 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 41 208 10 41 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 14 42 207 14 minecraft:stone
execute if score #zs room matches 2 run fill 42 208 14 42 208 14 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 13 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned 43 202 18 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned 56 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 50 201 6 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 47 201 16 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 51 201 3 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned 56 201 12 run function rlk:room/prop/f_grass
return 3
