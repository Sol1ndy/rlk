# 구역 건설 (normal13_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -24 13 200 -23 minecraft:gravel
execute if score #zs room matches 2 run fill 0 210 -29 0 210 -26 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -27 0 210 -24 minecraft:tuff
execute if score #zs room matches 2 run fill 0 203 -34 0 204 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -27 0 210 -24 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -31 0 204 -27 minecraft:calcite
execute if score #zs room matches 2 run fill 19 202 -29 19 204 -28 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 -27 19 201 -23 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -32 19 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 203 -34 19 206 -29 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 -39 19 210 -37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 209 -40 11 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 -40 0 210 -40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 12 204 -40 14 207 -40 minecraft:calcite
execute if score #zs room matches 2 run fill 11 209 -40 15 209 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 201 -21 6 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 8 201 -21 8 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 6 209 -21 10 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 210 -21 12 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 201 -21 13 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:podzol
execute if score #zs room matches 2 positioned 15 202 -33 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned 1 201 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 1 201 -29 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 16 202 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 15 201 -39 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 17 203 -22 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 17 201 -35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 10 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 6 201 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 18 209 -31 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 -30 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -29 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 -28 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -27 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -26 minecraft:short_grass keep
return 3
