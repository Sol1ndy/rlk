# 구역 건설 (normal16_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 25 11 200 26 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 200 31 8 200 33 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 12 200 23 16 200 24 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 200 33 7 200 35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 209 25 0 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 32 0 205 36 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 30 0 202 32 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 26 0 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 35 0 210 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 0 209 29 0 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 25 19 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 29 19 202 34 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 208 24 19 210 28 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 209 20 16 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 15 207 20 15 209 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 202 20 18 203 20 minecraft:stone
execute if score #zs room matches 2 run fill 8 201 20 8 210 20 minecraft:oak_log
execute if score #zs room matches 2 run fill 16 208 20 16 208 20 minecraft:stone
execute if score #zs room matches 2 run fill 10 206 20 10 206 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 201 39 11 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 4 201 39 4 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 8 206 39 13 209 39 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 17 201 39 17 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill 17 206 39 17 208 39 minecraft:stone
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 24 2 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 25 1 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 36 9 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 36 17 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 37 10 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 2 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 21 2 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 36 13 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 36 13 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 37 15 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 11 202 37 15 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 30 4 199 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 31 3 186 38 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 187 31 3 188 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 31 3 201 38 minecraft:air
execute if score #zs room matches 3 positioned 18 201 36 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned 12 201 32 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 18 201 35 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 15 201 31 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 6 201 23 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned 18 201 24 run function rlk:room/prop/f_moss
return 4
