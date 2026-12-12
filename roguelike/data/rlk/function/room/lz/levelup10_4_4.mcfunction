# 구역 건설 (levelup10_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 209 -11 40 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 -17 40 210 -17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 -9 59 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 201 -7 59 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 59 209 -14 59 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 -8 59 210 -8 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 46 201 -20 48 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 208 -20 40 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 56 210 -20 59 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 201 -1 45 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 52 201 -1 52 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 -9 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned 41 201 -7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 49 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 55 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 56 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 58 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 52 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 45 202 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 41 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 43 208 -13 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 43 208 -12 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 44 208 -12 minecraft:cherry_leaves[persistent=true] keep
return 3
