# 구역 건설 (levelup0_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 28 200 -10 31 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 210 -14 20 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 205 -13 20 206 -13 minecraft:calcite
execute if score #zs room matches 2 run fill 20 205 -17 20 205 -12 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 -13 20 210 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 208 -19 20 208 -18 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 205 -2 39 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 205 -7 39 206 -4 minecraft:calcite
execute if score #zs room matches 2 run fill 39 205 -11 39 205 -11 minecraft:calcite
execute if score #zs room matches 2 run fill 39 201 -18 39 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 39 206 -20 39 208 -18 minecraft:andesite
execute if score #zs room matches 2 run fill 39 209 -8 39 209 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 26 201 -20 26 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 27 202 -20 29 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 35 210 -20 38 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 207 -20 27 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 25 210 -1 29 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 37 209 -1 37 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 27 201 -1 32 203 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 23 210 -1 23 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 24 201 -1 24 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 27 201 -1 32 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -19 33 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -16 32 201 -15 minecraft:podzol
execute if score #zs room matches 2 positioned 34 201 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 30 202 -19 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned 25 202 -19 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 26 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 24 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 30 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 26 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 31 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 35 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 38 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 22 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 29 201 -7 run function rlk:room/prop/i_petal
return 3
