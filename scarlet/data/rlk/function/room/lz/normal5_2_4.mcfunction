# 구역 건설 (normal5_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -12 8 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill 3 200 -9 4 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 200 -14 7 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 1 200 -18 5 200 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -4 0 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -12 0 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 203 -16 0 206 -14 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 -4 0 204 -4 minecraft:andesite
execute if score #zs room matches 2 run fill 19 204 -10 19 204 -10 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 -4 19 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 -17 19 210 -17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 201 -14 19 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 201 -8 19 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 19 205 -5 19 205 -5 minecraft:calcite
execute if score #zs room matches 2 run fill 14 205 -20 19 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 210 -20 9 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 1 204 -20 2 206 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 3 202 -20 7 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 14 202 -20 17 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 206 -20 19 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 1 203 -1 1 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 208 -1 10 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 2 210 -1 2 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:podzol
execute if score #zs room matches 2 positioned 1 201 -4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 16 203 -12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 18 203 -19 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned 13 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 15 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 15 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 7 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 15 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 5 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 18 203 -12 run function rlk:room/prop/i_petal
return 3
