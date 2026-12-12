# 구역 건설 (normal4_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 14 -4 200 17 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 200 13 -9 200 15 minecraft:packed_mud
execute if score #zs room matches 2 run fill -14 200 7 -10 200 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 3 -20 201 5 minecraft:calcite
execute if score #zs room matches 2 run fill -20 208 3 -20 210 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 1 -20 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 2 -20 206 3 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 4 -1 210 4 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 203 14 -1 206 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 7 -1 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 4 -1 210 6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 10 -1 210 11 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 12 -1 204 15 minecraft:andesite
execute if score #zs room matches 2 run fill -19 201 0 -19 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -19 209 0 -14 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 210 0 -10 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 209 0 -5 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -15 207 0 -10 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 209 19 -9 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -10 208 19 -10 208 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 201 19 -7 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill -15 210 19 -13 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -8 201 1 -7 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 2 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 3 -6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 3 -2 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 4 -8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 4 -3 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 12 -3 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 1 -2 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 1 -2 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 3 -3 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 3 -3 202 3 minecraft:podzol
execute if score #zs room matches 2 positioned -5 202 9 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned -14 201 3 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned -15 201 10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -14 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -15 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 17 run function rlk:room/prop/i_grass
return 3
