# 구역 건설 (first7_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 8 13 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 12 10 200 14 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 210 10 0 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 2 0 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 8 0 207 10 minecraft:andesite
execute if score #zs room matches 2 run fill 19 204 4 19 205 9 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 1 19 201 6 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 1 19 210 1 minecraft:andesite
execute if score #zs room matches 2 run fill 19 208 13 19 208 13 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 7 19 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 15 19 210 17 minecraft:andesite
execute if score #zs room matches 2 run fill 8 202 0 12 202 0 minecraft:tuff
execute if score #zs room matches 2 run fill 13 209 0 13 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 208 0 10 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 17 201 0 17 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 1 208 19 4 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill 4 202 19 5 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill 13 201 19 13 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 10 202 19 11 202 19 minecraft:calcite
execute if score #zs room matches 2 run fill 9 209 19 9 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 4 2 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 4 7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 5 1 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 6 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 11 1 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 12 2 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 16 6 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 18 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 18 14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 5 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 4 5 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 5 2 201 6 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 5 2 202 6 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 6 1 201 10 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 6 1 202 10 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 6 4 201 10 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 6 4 202 10 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 10 2 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 10 2 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 13 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 16 13 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 12 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 18 12 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 3 202 10 minecraft:dirt
execute if score #zs room matches 2 run fill 3 203 6 3 203 10 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 7 2 202 9 minecraft:dirt
execute if score #zs room matches 2 run fill 2 203 7 2 203 9 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 11 4 207 12 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 3 208 11 4 208 12 minecraft:podzol
execute if score #zs room matches 2 positioned 8 201 1 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 5 202 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 2 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 4 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 8 203 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 1 202 5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 1 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 4 209 11 minecraft:cherry_leaves[persistent=true] keep
return 3
