# 구역 건설 (root0_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -15 200 -5 -14 200 -4 minecraft:gravel
execute if score #zs room matches 3 run fill 9 200 -10 11 200 -9 minecraft:gravel
execute if score #zs room matches 3 run fill -20 202 -3 -20 205 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -20 209 -13 -20 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 202 -14 -20 203 -12 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 209 -6 -20 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 205 -3 -20 208 -3 minecraft:andesite
execute if score #zs room matches 3 run fill -16 209 -20 -12 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -18 210 -20 -14 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -18 210 -20 -18 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -13 208 -1 -8 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -1 -20 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -9 201 -1 -9 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 209 -1 -20 210 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -7 210 -1 -5 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 205 -19 19 207 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 205 -6 19 208 -4 minecraft:andesite
execute if score #zs room matches 3 run fill 19 209 -15 19 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -9 19 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 15 210 -20 18 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 210 -20 17 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 15 204 -20 16 206 -20 minecraft:calcite
execute if score #zs room matches 3 run fill 9 209 -1 9 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 9 209 -1 10 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 3 201 -1 3 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 4 201 -19 6 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -19 16 201 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -17 6 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -16 15 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -15 13 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -14 14 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -13 18 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -12 15 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -4 4 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 -3 -6 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -3 2 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -2 -12 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 7 201 -19 13 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill 7 202 -19 13 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -4 -12 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 -4 -12 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -4 2 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -4 2 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -3 -8 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -3 -8 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -3 1 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -3 1 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -2 -2 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -2 -2 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -2 4 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 208 -2 4 208 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -17 4 207 -16 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 208 -17 4 208 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -2 2 207 -2 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -1 208 -2 2 208 -2 minecraft:podzol
execute if score #zs room matches 4 positioned -9 201 -15 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 4 positioned 15 202 -7 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 4 positioned 9 202 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 10 201 -2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 11 203 -19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 6 201 -5 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 4 positioned 8 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -13 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 9 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 7 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 0 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -17 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -10 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 15 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -12 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -2 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -11 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 9 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -13 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 5 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 5 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 1 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 run setblock 1 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 209 -16 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -2 minecraft:short_grass keep
execute if score #zs room matches 5 positioned -2 201 -15 run function rlk:room/prop/i_sakura_big
return 5
