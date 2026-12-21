# 구역 건설 (levelup4_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 16 200 47 17 200 49 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 43 11 200 44 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 200 43 2 200 45 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 52 0 208 53 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 53 0 210 57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 52 0 209 55 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 49 0 210 50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 41 0 201 44 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 55 0 208 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 55 19 201 58 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 47 19 210 52 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 58 19 209 59 minecraft:andesite
execute if score #zs room matches 2 run fill 5 210 40 10 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 209 40 9 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 209 40 6 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 208 40 10 210 40 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 210 40 19 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 209 59 18 210 59 minecraft:calcite
execute if score #zs room matches 2 run fill 15 202 59 17 205 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 209 59 2 210 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 15 201 54 17 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 55 14 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 55 18 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 56 12 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 56 18 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 58 11 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 55 15 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 55 15 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 56 14 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 56 14 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 56 17 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 56 17 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 58 12 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 58 12 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 58 18 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 58 18 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 50 4 206 50 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 3 207 50 4 207 50 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 49 4 206 49 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 3 207 49 4 207 49 minecraft:podzol
execute if score #zs room matches 2 positioned 5 201 54 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 2 positioned 14 203 58 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 15 201 47 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 1 201 41 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 16 201 44 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 12 201 41 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 201 46 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 1 201 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 6 201 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 14 201 51 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 17 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 4 201 54 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 4 201 47 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 4 208 49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 208 50 minecraft:short_grass keep
return 3
