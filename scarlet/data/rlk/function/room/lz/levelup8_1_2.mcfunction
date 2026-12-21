# 구역 건설 (levelup8_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -2 200 10 -1 200 11 minecraft:moss_block
execute if score #zs room matches 3 run fill -14 200 14 -11 200 16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -19 200 9 -16 200 10 minecraft:moss_block
execute if score #zs room matches 3 run fill -3 200 10 1 200 12 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 210 7 -20 210 9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 209 5 -20 210 10 minecraft:stone
execute if score #zs room matches 3 run fill -20 210 2 -20 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 209 0 -12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -8 209 0 -4 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -10 208 0 -10 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -12 210 19 -10 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 208 19 -12 210 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 209 19 -16 210 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 201 3 19 210 3 minecraft:oak_log
execute if score #zs room matches 3 run fill 19 210 16 19 210 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill 19 201 16 19 210 16 minecraft:oak_log
execute if score #zs room matches 4 run fill 19 201 14 19 202 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 13 19 208 18 minecraft:stone
execute if score #zs room matches 4 run fill 4 205 0 9 205 0 minecraft:stone
execute if score #zs room matches 4 run fill 10 209 0 13 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 209 0 12 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 8 201 0 10 201 0 minecraft:stone
execute if score #zs room matches 4 run fill 14 201 0 16 203 0 minecraft:moss_block
execute if score #zs room matches 4 run fill 7 209 0 7 210 0 minecraft:stone
execute if score #zs room matches 4 run fill 14 210 19 18 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 209 19 18 210 19 minecraft:moss_block
execute if score #zs room matches 4 run fill 4 210 19 7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 14 210 19 15 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 15 209 19 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 4 208 19 8 210 19 minecraft:stone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -14 201 1 -11 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 1 -6 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 2 -13 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 2 -5 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 3 -14 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 3 -5 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 4 -4 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 5 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -5 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -6 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 10 15 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 11 -5 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 11 16 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 12 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 15 1 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 15 7 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 16 1 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 16 17 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 18 0 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 18 8 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 18 16 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 1 -10 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 1 -10 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 2 -11 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 2 -11 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 2 -8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 2 -8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 3 -13 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 3 -13 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 3 -7 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 3 -7 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 5 -6 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 5 -6 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 12 15 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 12 15 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 13 16 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 13 16 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 14 -6 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 15 -7 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 15 -5 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 15 -5 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 15 13 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 15 13 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 16 -1 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 16 -1 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 8 201 16 9 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 8 202 16 9 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 16 15 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 16 15 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 18 -2 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 18 -2 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 18 11 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 18 11 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 18 14 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 18 14 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 15 15 202 15 minecraft:dirt
execute if score #zs room matches 4 run fill 14 203 15 15 203 15 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 16 14 202 17 minecraft:dirt
execute if score #zs room matches 4 run fill 10 203 16 14 203 17 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 18 12 202 18 minecraft:dirt
execute if score #zs room matches 4 run fill 12 203 18 12 203 18 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 12 18 207 13 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill 17 208 12 18 208 13 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 17 -6 207 17 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -6 208 17 -6 208 17 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 14 18 207 15 minecraft:stone
execute if score #zs room matches 4 run fill 17 208 14 18 208 15 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 17 -7 207 18 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 17 -7 208 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 18 -6 207 18 minecraft:stone
execute if score #zs room matches 4 run fill -6 208 18 -6 208 18 minecraft:podzol
execute if score #zs room matches 4 positioned 5 201 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 4 positioned 4 201 17 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 4 positioned -14 201 9 run function rlk:room/prop/f_moss
execute if score #zs room matches 4 positioned 0 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -3 201 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -19 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 0 201 6 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -19 201 18 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 16 201 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned 16 203 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 2 201 13 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned -16 201 10 run function rlk:room/prop/f_grass
execute if score #zs room matches 4 positioned 14 201 2 run function rlk:room/prop/f_grass
return 5
