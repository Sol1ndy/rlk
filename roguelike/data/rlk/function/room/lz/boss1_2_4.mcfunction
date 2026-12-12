# 구역 건설 (boss1_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -36 200 -16 -34 200 -15 minecraft:packed_mud
execute if score #zs room matches 5 run fill -19 200 -6 -16 200 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -39 200 -13 -35 200 -11 minecraft:gravel
execute if score #zs room matches 5 run fill -6 200 -5 -5 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -5 200 -24 -4 200 -21 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 207 -32 -40 210 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -40 205 -23 -40 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -39 -40 210 -38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -38 204 -40 -35 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -39 208 -40 -35 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 206 -40 -25 209 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -30 205 -40 -26 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -40 210 -16 -40 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 202 -5 -40 202 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -40 201 -16 -40 210 -16 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -20 -40 210 -16 minecraft:calcite
execute if score #zs room matches 5 run fill -40 207 -9 -40 209 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -24 204 -1 -22 204 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -27 210 -1 -27 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 201 -1 -34 201 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -40 204 -1 -40 205 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -1 206 -30 -1 209 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -1 203 -37 -1 206 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 202 -25 -1 205 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -1 209 -33 -1 210 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 209 -23 -1 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -20 204 -40 -20 206 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 210 -40 -5 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -18 203 -40 -13 203 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -10 203 -40 -10 206 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -8 207 -40 -7 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -6 210 -40 -3 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 -16 -1 210 -15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 -4 -1 206 -4 minecraft:andesite
execute if score #zs room matches 5 run fill -1 207 -9 -1 208 -7 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 203 -10 -1 203 -6 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -11 -1 210 -10 minecraft:andesite
execute if score #zs room matches 5 run fill -12 201 -1 -12 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -7 207 -1 -4 208 -1 minecraft:calcite
execute if score #zs room matches 5 run fill -2 201 -1 -2 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -20 202 -1 -15 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 positioned -23 201 -35 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 5 positioned -13 201 -36 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 5 positioned -34 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -14 201 -18 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -33 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -25 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -21 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -14 201 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -22 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -11 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -10 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -23 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -3 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -24 201 -39 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -14 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -2 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -29 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -39 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -9 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -23 201 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -16 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -20 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -28 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -25 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -7 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -25 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -24 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -38 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -5 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -14 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -26 201 -21 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -10 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -21 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -29 201 -31 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -21 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -35 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -21 201 -33 run function rlk:room/prop/i_petal
return 6
