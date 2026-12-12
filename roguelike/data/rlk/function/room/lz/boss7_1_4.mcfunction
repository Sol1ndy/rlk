# 구역 건설 (boss7_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 1 17 200 2 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 201 3 0 210 3 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 209 4 0 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 4 0 206 7 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 10 0 210 10 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 8 0 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 5 0 210 10 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 0 19 203 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 1 19 208 2 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 7 19 204 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 206 2 19 206 5 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 14 19 203 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 208 0 11 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 204 0 1 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill 4 203 0 8 204 0 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 0 11 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 19 5 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill 2 202 19 7 202 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 209 19 8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 201 19 8 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 5 201 11 5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 12 4 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 13 3 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 17 4 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 18 14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 14 4 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 14 4 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 15 5 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 15 5 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 16 13 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 16 13 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 17 6 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 17 6 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 17 13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 17 13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 18 7 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 18 7 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 18 11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 11 202 18 11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 17 11 202 17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 17 11 203 17 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 10 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill 8 203 18 10 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 2 2 206 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 1 207 2 2 207 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 1 2 206 1 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 1 207 1 2 207 1 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned 6 201 1 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 4 201 4 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned 4 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 4 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 3 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 15 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 18 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 1 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 14 201 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 7 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 10 204 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock 1 208 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 1 208 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 2 208 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 11 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 12 209 4 minecraft:cherry_leaves[persistent=true] keep
return 3
