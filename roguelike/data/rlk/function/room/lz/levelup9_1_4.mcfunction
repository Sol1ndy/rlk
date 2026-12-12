# 구역 건설 (levelup9_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -13 200 2 -11 200 4 minecraft:packed_mud
execute if score #zs room matches 3 run fill 13 200 13 14 200 15 minecraft:moss_block
execute if score #zs room matches 3 run fill -5 200 14 -2 200 17 minecraft:moss_block
execute if score #zs room matches 3 run fill 9 200 16 10 200 17 minecraft:packed_mud
execute if score #zs room matches 3 run fill -20 210 11 -20 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 203 1 -20 206 1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 205 0 -20 207 5 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 206 6 -20 209 8 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 18 -20 210 19 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 11 -20 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -14 201 0 -14 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -13 204 0 -13 207 0 minecraft:tuff
execute if score #zs room matches 3 run fill -8 202 0 -6 202 0 minecraft:andesite
execute if score #zs room matches 3 run fill -6 201 0 -6 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 203 19 -15 206 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 209 19 -12 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -12 209 19 -8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 209 19 -15 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -16 210 19 -12 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 209 19 -13 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 209 12 19 210 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 2 19 210 3 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 9 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 203 3 19 203 8 minecraft:moss_block
execute if score #zs room matches 3 run fill 1 210 0 6 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 209 0 14 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 202 0 10 204 0 minecraft:tuff
execute if score #zs room matches 3 run fill 2 206 0 6 207 0 minecraft:moss_block
execute if score #zs room matches 3 run fill 7 209 0 12 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 201 0 1 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 6 209 19 10 210 19 minecraft:calcite
execute if score #zs room matches 3 run fill 11 209 19 14 210 19 minecraft:andesite
execute if score #zs room matches 3 run fill 10 209 19 14 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 209 19 5 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 10 210 19 15 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 14 203 19 14 204 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 1 -7 201 1 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 1 15 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 2 -8 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 2 12 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 2 16 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 3 -9 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 3 1 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 3 17 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 4 18 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 5 -7 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 5 0 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 5 13 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -5 201 10 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 6 14 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 8 15 201 9 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 14 -8 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 15 -12 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 16 -13 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 17 -9 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 18 -14 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 1 -3 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 1 -3 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 2 -7 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -7 202 2 -7 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 3 -8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 3 -8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 3 0 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -1 202 3 0 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 3 15 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 3 15 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 4 -2 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 4 -2 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 4 12 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 4 12 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 4 16 201 6 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 4 16 202 6 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 5 -5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 5 -5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 5 15 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 5 15 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 6 15 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 6 15 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 15 -10 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 15 -10 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 16 -12 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 16 -12 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 3 -2 202 3 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 3 -2 203 3 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 4 -5 202 4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 203 4 -5 203 4 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 16 18 206 16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 18 207 16 18 207 16 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 14 18 206 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 17 207 14 18 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 16 17 206 16 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 17 207 16 17 207 16 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 1 -1 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -2 208 1 -1 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 2 2 207 2 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 0 208 2 2 208 2 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 1 2 207 1 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 0 208 1 2 208 1 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 2 -1 207 2 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -2 208 2 -1 208 2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 3 11 207 4 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 10 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 4 positioned -3 201 15 run function rlk:room/prop/i_shop
execute if score #zs room matches 4 positioned 5 201 14 run function rlk:room/prop/i_house_a
execute if score #zs room matches 4 positioned -10 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 5 201 9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 2 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 15 203 3 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 4 positioned -15 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -6 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -12 202 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -17 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 9 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -4 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 5 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -3 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 13 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -2 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -13 201 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -4 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 5 201 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -9 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -1 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 14 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -16 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 run setblock -2 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -1 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 0 209 2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 1 209 2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 2 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 209 3 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 11 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 18 208 14 minecraft:short_grass keep
execute if score #zs room matches 5 positioned 13 201 14 run function rlk:room/prop/i_sakura_big
return 5
