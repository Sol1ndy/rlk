# 구역 건설 (normal9_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 -38 8 200 -37 minecraft:gravel
execute if score #zs room matches 2 run fill 13 200 -35 15 200 -34 minecraft:gravel
execute if score #zs room matches 2 run fill 15 200 -31 18 200 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 -39 0 205 -38 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -37 0 210 -33 minecraft:calcite
execute if score #zs room matches 2 run fill 0 205 -40 0 205 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 0 202 -25 0 204 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -34 0 210 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 -22 19 210 -22 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -37 19 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -28 19 210 -27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 206 -40 15 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 2 209 -40 4 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 203 -40 7 205 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 3 209 -40 3 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 -21 12 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 2 201 -21 2 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 8 209 -21 11 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -35 8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -34 5 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -33 2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -33 5 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -32 1 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -27 2 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -27 4 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -33 4 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -33 4 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -32 2 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -32 2 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -27 3 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -27 3 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 16 201 -36 run function rlk:room/prop/i_shop_r2
execute if score #zs room matches 2 positioned 15 201 -28 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned 4 202 -27 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 3 203 -32 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 5 202 -29 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 3 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 1 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 12 201 -24 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 11 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 9 201 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 14 201 -26 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 16 201 -30 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 8 201 -29 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 -25 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 5 209 -36 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 6 209 -36 minecraft:cherry_leaves[persistent=true] keep
return 3
