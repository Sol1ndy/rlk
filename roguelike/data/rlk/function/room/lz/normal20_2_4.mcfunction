# 구역 건설 (normal20_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 -11 -29 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 206 -8 -40 207 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 202 -7 -40 205 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 -8 -40 208 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -40 204 -20 -40 205 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -21 203 -5 -21 206 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 -3 -21 202 -3 minecraft:calcite
execute if score #zs room matches 2 run fill -21 207 -16 -21 210 -13 minecraft:andesite
execute if score #zs room matches 2 run fill -31 209 -20 -30 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 202 -20 -30 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 210 -20 -28 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 201 -20 -37 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -38 201 -20 -38 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -27 210 -20 -26 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -26 209 -1 -26 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 206 -1 -31 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -32 210 -1 -28 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 204 -1 -26 206 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -31 201 -19 -30 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -19 -22 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -18 -31 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -17 -30 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -17 -22 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -16 -27 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -15 -28 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -19 -29 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 -19 -29 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -19 -23 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -19 -23 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -18 -30 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -18 -30 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -18 -24 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -18 -24 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -18 -22 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -18 -22 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -17 -27 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 -17 -27 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -16 -28 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 -16 -28 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -24 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -19 -24 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -18 -27 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -18 -27 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -17 -28 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -28 203 -17 -28 203 -17 minecraft:podzol
execute if score #zs room matches 2 positioned -37 201 -11 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned -36 201 -14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -39 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -36 201 -7 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -29 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -23 203 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -36 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -25 201 -15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -37 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -33 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -34 201 -14 run function rlk:room/prop/i_petal
return 3
