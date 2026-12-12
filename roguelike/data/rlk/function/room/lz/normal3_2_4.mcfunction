# 구역 건설 (normal3_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 33 8 200 35 minecraft:gravel
execute if score #zs room matches 2 run fill 7 200 34 8 200 36 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 203 28 0 204 30 minecraft:calcite
execute if score #zs room matches 2 run fill 0 207 21 0 210 24 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 34 0 210 34 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 31 0 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 28 0 208 31 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 28 0 204 28 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 22 19 206 27 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 20 19 210 24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 205 36 19 208 36 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 32 19 210 36 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 208 20 13 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill 7 210 20 12 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 20 7 202 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 201 20 12 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 15 205 20 19 206 20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 207 39 12 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 201 39 17 203 39 minecraft:calcite
execute if score #zs room matches 2 run fill 4 201 39 4 201 39 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 26 5 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 27 4 201 27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 28 2 201 28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 21 2 201 27 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 21 2 202 27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 26 1 201 27 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 26 1 202 27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 26 3 201 26 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 26 3 202 26 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 1 202 25 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 21 1 203 25 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 37 7 205 37 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 5 206 37 7 206 37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 38 7 205 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 6 206 38 7 206 38 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 38 5 205 38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 5 206 38 5 206 38 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 29 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 3 201 36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 4 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 18 201 32 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 3 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 10 201 24 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 18 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 4 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 28 run function rlk:room/prop/i_petal
return 3
