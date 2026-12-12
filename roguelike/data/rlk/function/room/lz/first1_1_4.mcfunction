# 구역 건설 (first1_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -11 13 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 200 -19 5 200 -18 minecraft:gravel
execute if score #zs room matches 2 run fill 2 200 -10 3 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill 0 203 -4 0 206 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -19 0 210 -19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 -7 0 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -17 0 205 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -9 0 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 204 -8 19 207 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 -13 19 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -17 19 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -16 19 209 -11 minecraft:tuff
execute if score #zs room matches 2 run fill 10 210 -20 11 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 208 -20 11 208 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 3 210 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 209 -20 11 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 17 201 -20 17 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 9 205 -1 13 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 208 -1 12 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 6 201 -1 7 201 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 209 -1 3 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -4 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -3 6 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -3 6 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -3 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 11 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -3 11 203 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 5 202 -5 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 7 202 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 8 203 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 12 203 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 3 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 18 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 4 201 -17 run function rlk:room/prop/i_petal
return 3
