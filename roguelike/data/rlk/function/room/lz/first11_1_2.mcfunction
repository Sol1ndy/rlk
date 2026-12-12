# 구역 건설 (first11_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 6 12 200 9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 13 200 13 16 200 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 11 12 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 204 9 0 207 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 0 0 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 208 6 0 210 8 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 12 0 207 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 14 19 210 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 13 19 208 13 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 11 19 210 12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 19 201 11 19 210 11 minecraft:oak_log
execute if score #zs room matches 2 run fill 19 206 12 19 206 16 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 10 19 201 13 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 208 0 16 208 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 10 202 0 15 202 0 minecraft:stone
execute if score #zs room matches 2 run fill 8 208 0 9 210 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 13 208 19 17 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 208 19 4 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 207 19 2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 202 19 14 202 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 204 19 8 206 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 7 204 19 10 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 4 201 3 6 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 4 2 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 4 8 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 6 1 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 6 5 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 9 3 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 10 4 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 4 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 6 4 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 9 4 201 9 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 9 4 202 9 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 17 201 8 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned 17 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 18 201 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 1 201 14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 15 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 5 202 7 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 11 201 11 run function rlk:room/prop/f_grass
return 3
