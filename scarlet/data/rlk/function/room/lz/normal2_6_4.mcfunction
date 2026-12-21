# 구역 건설 (normal2_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 25 200 3 27 200 5 minecraft:packed_mud
execute if score #zs room matches 2 run fill 32 200 4 36 200 5 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 207 8 20 210 10 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 2 20 210 2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 207 4 20 208 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 11 20 210 13 minecraft:tuff
execute if score #zs room matches 2 run fill 39 209 0 39 210 3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 205 18 39 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill 39 202 13 39 202 18 minecraft:calcite
execute if score #zs room matches 2 run fill 39 201 1 39 210 1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 33 209 0 37 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 0 23 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 207 0 39 207 0 minecraft:calcite
execute if score #zs room matches 2 run fill 37 205 0 38 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 23 209 19 24 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 31 210 19 36 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill 21 203 19 22 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 209 19 29 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 210 19 36 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 3 23 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 4 21 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 5 23 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 6 25 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 7 25 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 8 22 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 24 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 5 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 5 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 6 23 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 6 23 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 7 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 7 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 30 186 15 39 199 19 minecraft:stone
execute if score #zs room matches 3 run fill 31 186 16 38 186 18 minecraft:dirt
execute if score #zs room matches 3 run fill 31 187 16 38 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 31 189 16 38 201 18 minecraft:air
execute if score #zs room matches 3 positioned 24 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 21 201 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 38 201 4 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 3 positioned 23 203 6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 3 positioned 35 201 12 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 3 positioned 27 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 36 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 30 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 27 201 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 31 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 27 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 24 203 7 run function rlk:room/prop/i_petal
return 4
