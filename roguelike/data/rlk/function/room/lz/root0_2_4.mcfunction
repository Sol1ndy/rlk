# 구역 건설 (root0_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 -5 -26 200 -3 minecraft:packed_mud
execute if score #zs room matches 2 run fill -27 200 -17 -26 200 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 200 -11 -33 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 209 -11 -40 210 -11 minecraft:calcite
execute if score #zs room matches 2 run fill -40 201 -12 -40 210 -12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -40 210 -11 -40 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -20 -40 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -40 201 -12 -40 204 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 -6 -40 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 205 -6 -21 205 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -13 -21 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 -15 -21 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 203 -7 -21 204 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -37 205 -20 -34 207 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -36 210 -20 -31 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 -20 -34 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -1 -36 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -34 201 -1 -34 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -36 210 -1 -34 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 206 -1 -37 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -30 210 -1 -30 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -19 -34 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -18 -34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -17 -33 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -6 -35 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -5 -33 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -4 -35 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -3 -37 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -19 -37 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -19 -37 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -18 -36 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -18 -36 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -14 -38 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -13 -39 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -6 -38 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -6 -38 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -5 -36 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -5 -36 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 206 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -27 207 -19 -25 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -28 206 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -28 207 -19 -28 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -29 201 -4 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -33 201 -2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -29 201 -15 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -34 202 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -29 201 -3 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -27 201 -4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -37 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -28 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -22 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -28 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -23 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -24 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -35 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -27 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -26 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -25 208 -19 minecraft:cherry_leaves[persistent=true] keep
return 3
