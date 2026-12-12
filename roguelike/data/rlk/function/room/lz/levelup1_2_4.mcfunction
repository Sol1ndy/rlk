# 구역 건설 (levelup1_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 3 23 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 21 200 11 24 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 202 8 20 205 11 minecraft:calcite
execute if score #zs room matches 2 run fill 20 208 14 20 208 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 205 6 20 208 11 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 11 20 210 11 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 204 15 39 207 16 minecraft:calcite
execute if score #zs room matches 2 run fill 39 209 11 39 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 13 39 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 208 14 39 208 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 210 0 34 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 36 210 0 39 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill 32 210 0 36 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 202 0 33 202 0 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 19 32 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 30 201 19 30 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 23 210 19 26 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 34 203 19 38 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill 35 207 19 39 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:podzol
execute if score #zs room matches 2 positioned 32 201 15 run function rlk:room/prop/i_shop
execute if score #zs room matches 2 positioned 22 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 25 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 25 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 35 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 22 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 31 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 23 201 11 run function rlk:room/prop/i_petal
return 3
