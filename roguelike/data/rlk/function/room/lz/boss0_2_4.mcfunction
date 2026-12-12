# 구역 건설 (boss0_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill -7 200 -17 -5 200 -16 minecraft:moss_block
execute if score #zs room matches 5 run fill -7 200 -9 -4 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 -22 -15 200 -20 minecraft:moss_block
execute if score #zs room matches 5 run fill -14 200 -30 -12 200 -28 minecraft:packed_mud
execute if score #zs room matches 5 run fill -13 200 -18 -11 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill -6 200 -23 -4 200 -20 minecraft:gravel
execute if score #zs room matches 5 run fill -33 200 -5 -31 200 -2 minecraft:packed_mud
execute if score #zs room matches 5 run fill -37 200 -37 -33 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -29 200 -32 -28 200 -29 minecraft:packed_mud
execute if score #zs room matches 5 run fill -14 200 -13 -13 200 -11 minecraft:gravel
execute if score #zs room matches 5 run fill -7 200 -12 -4 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 208 -28 -40 208 -28 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 201 -32 -40 210 -32 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -34 -40 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -35 -40 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -40 -40 207 -38 minecraft:cobblestone
execute if score #zs room matches 5 run fill -36 201 -40 -36 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -28 208 -40 -28 208 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -26 201 -40 -25 202 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -19 -40 203 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -14 -40 210 -14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -40 209 -7 -40 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -39 201 -1 -38 202 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -33 207 -1 -29 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -1 -31 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -24 -1 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 -25 -1 204 -21 minecraft:calcite
execute if score #zs room matches 5 run fill -1 202 -35 -1 205 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -40 -8 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -8 205 -40 -7 206 -40 minecraft:calcite
execute if score #zs room matches 5 run fill -10 208 -40 -5 210 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -1 202 -10 -1 202 -10 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 -20 -1 202 -18 minecraft:calcite
execute if score #zs room matches 5 run fill -1 209 -6 -1 210 -6 minecraft:calcite
execute if score #zs room matches 5 run fill -5 201 -1 -5 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 5 run fill -17 204 -1 -12 206 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -14 210 -1 -14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 5 run fill -10 205 -1 -7 205 -1 minecraft:cobblestone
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
execute if score #zs room matches 5 positioned -4 201 -35 run function rlk:room/prop/i_house_b_r2
execute if score #zs room matches 5 positioned -25 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -31 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -3 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -6 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -18 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -4 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -20 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -23 201 -37 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -28 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -28 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -8 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -7 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -35 201 -22 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -29 201 -32 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -26 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -39 201 -22 run function rlk:room/prop/i_flower
execute if score #zs room matches 5 positioned -16 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -19 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -24 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -27 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -21 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -4 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -15 201 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -32 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -31 201 -33 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -22 201 -24 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -14 201 -29 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -7 201 -20 run function rlk:room/prop/i_petal
execute if score #zs room matches 5 positioned -15 201 -20 run function rlk:room/prop/i_grass
execute if score #zs room matches 5 positioned -37 201 -22 run function rlk:room/prop/i_grass
return 6
