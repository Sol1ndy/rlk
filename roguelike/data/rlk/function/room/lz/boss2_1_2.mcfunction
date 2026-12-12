# 구역 건설 (boss2_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 9 10 200 10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 11 200 4 15 200 5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 0 202 11 0 204 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 205 9 0 208 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 205 12 0 206 16 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 11 0 209 15 minecraft:stone
execute if score #zs room matches 2 run fill 0 209 0 0 209 5 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 1 0 205 6 minecraft:stone
execute if score #zs room matches 2 run fill 19 210 18 19 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 13 19 210 16 minecraft:stone
execute if score #zs room matches 2 run fill 19 208 13 19 209 13 minecraft:stone
execute if score #zs room matches 2 run fill 4 210 0 5 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 0 2 201 0 minecraft:stone
execute if score #zs room matches 2 run fill 15 201 0 15 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill 6 209 0 10 209 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 209 19 9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 205 19 16 207 19 minecraft:stone
execute if score #zs room matches 2 run fill 3 201 19 7 202 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 5 2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 4 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 7 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 6 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned 8 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 1 202 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 15 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned 5 202 12 run function rlk:room/prop/f_petal
return 3
