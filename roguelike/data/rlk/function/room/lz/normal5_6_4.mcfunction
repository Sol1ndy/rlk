# 구역 건설 (normal5_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -5 200 28 -2 200 30 minecraft:gravel
execute if score #zs room matches 3 run fill -13 200 7 -11 200 9 minecraft:packed_mud
execute if score #zs room matches 3 run fill -16 200 5 -13 200 8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -17 200 3 -16 200 4 minecraft:gravel
execute if score #zs room matches 3 run fill -8 200 1 -6 200 2 minecraft:packed_mud
execute if score #zs room matches 3 run fill -20 207 12 -20 208 12 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 9 -20 210 9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 209 7 -20 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 206 6 -20 207 11 minecraft:tuff
execute if score #zs room matches 3 run fill -20 206 10 -20 208 15 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 12 -20 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -1 205 12 -1 206 16 minecraft:calcite
execute if score #zs room matches 3 run fill -1 209 15 -1 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 210 14 -1 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 201 1 -1 210 1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -1 210 2 -1 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -2 209 0 -1 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 201 0 -15 202 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 209 0 -11 210 0 minecraft:calcite
execute if score #zs room matches 3 run fill -3 206 0 -1 208 0 minecraft:andesite
execute if score #zs room matches 3 run fill -17 205 0 -12 206 0 minecraft:calcite
execute if score #zs room matches 4 run fill -20 206 34 -20 207 38 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 31 -20 208 32 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 28 -20 206 30 minecraft:moss_block
execute if score #zs room matches 4 run fill -20 209 32 -20 209 35 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 31 -20 210 31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 22 -1 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill -1 208 29 -1 208 29 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 33 -1 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -17 210 39 -12 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 202 39 -6 202 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 210 39 -7 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -11 204 39 -9 206 39 minecraft:andesite
execute if score #zs room matches 4 run fill -11 207 39 -10 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -5 201 13 -2 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 15 -13 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 16 -15 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 24 -16 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 26 -18 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 28 -11 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 29 -14 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 29 -9 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 30 -12 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 30 -8 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 31 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 32 -3 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 33 -2 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 36 -10 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 37 -11 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 38 -13 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -16 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 16 -16 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 30 -11 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 30 -11 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 31 -10 201 35 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 31 -10 202 35 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -9 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 32 -9 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 34 -4 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 34 -4 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 35 -3 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 35 -3 202 38 minecraft:podzol
execute if score #zs room matches 4 positioned -15 201 7 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 4 positioned -11 202 38 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -10 202 29 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -12 202 31 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 4 positioned -5 202 16 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 4 positioned -7 203 34 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -8 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -9 201 11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -15 202 18 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -9 201 25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -12 201 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -12 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -12 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -10 203 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -17 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -19 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -4 203 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -4 201 30 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -19 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -11 201 19 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -14 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -11 203 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -5 203 34 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -16 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -11 201 22 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 203 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -5 202 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -15 202 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -9 201 22 run function rlk:room/prop/i_flower
return 5
