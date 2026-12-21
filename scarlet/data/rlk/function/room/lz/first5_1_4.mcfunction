# 구역 건설 (first5_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 8 16 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 8 200 4 10 200 7 minecraft:gravel
execute if score #zs room matches 2 run fill 0 204 10 0 207 13 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 13 0 210 13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 202 0 0 205 5 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 207 19 0 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 3 19 207 5 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 10 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 9 19 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 210 0 7 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 208 0 7 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 0 12 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 203 0 5 206 0 minecraft:tuff
execute if score #zs room matches 2 run fill 14 204 0 18 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill 2 210 19 4 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 19 5 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 201 19 4 201 19 minecraft:tuff
execute if score #zs room matches 2 run fill 11 210 19 13 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 206 19 9 209 19 minecraft:andesite
execute if score #zs room matches 2 run fill 10 206 19 12 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 11 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 2 positioned 5 201 4 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 2 positioned 16 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 16 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 18 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 8 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 2 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 13 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 3 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 16 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 4 201 7 run function rlk:room/prop/i_sakura_big
return 3
