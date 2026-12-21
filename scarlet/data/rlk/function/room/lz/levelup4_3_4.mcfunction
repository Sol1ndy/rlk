# 구역 건설 (levelup4_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 27 26 200 28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 25 200 33 28 200 36 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 31 200 33 34 200 34 minecraft:packed_mud
execute if score #zs room matches 2 run fill 29 200 32 30 200 33 minecraft:gravel
execute if score #zs room matches 2 run fill 20 201 31 20 210 31 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 205 36 20 206 37 minecraft:tuff
execute if score #zs room matches 2 run fill 39 209 30 39 210 34 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 26 39 210 31 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 26 39 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 203 20 33 203 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 202 20 27 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 27 210 20 31 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 209 20 30 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 37 204 39 38 205 39 minecraft:andesite
execute if score #zs room matches 2 run fill 27 210 39 30 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 201 39 26 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 201 39 20 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 33 201 35 33 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 36 32 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 37 34 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 38 38 201 38 minecraft:podzol
execute if score #zs room matches 2 positioned 28 201 25 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 35 201 27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 32 201 21 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned 21 201 28 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 38 201 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 32 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 37 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 24 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 27 201 23 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 28 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 28 201 33 run function rlk:room/prop/i_grass
return 3
