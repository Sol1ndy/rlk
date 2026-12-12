# 구역 건설 (levelup4_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -17 200 -4 -16 200 -3 minecraft:moss_block
execute if score #zs room matches 3 run fill 12 200 -8 15 200 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -9 -20 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 210 -8 -20 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -3 -20 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -4 202 -20 -1 202 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -10 209 -20 -10 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -20 206 -20 -19 206 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -9 207 -20 -7 209 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 210 -20 -2 210 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -10 209 -1 -10 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -5 207 -1 -5 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 201 -1 -18 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -6 209 -1 -2 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -13 201 -1 -13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -15 210 -1 -10 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 201 -11 19 210 -11 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 19 207 -12 19 207 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 19 210 -6 19 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 210 -8 19 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 19 202 -10 19 204 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 19 205 -8 19 208 -4 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -20 10 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill 16 201 -20 18 204 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill 17 209 -20 19 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 2 210 -1 2 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 210 -1 17 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 2 209 -1 4 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 5 206 -1 5 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 5 202 -1 7 202 -1 minecraft:calcite
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -18 -19 201 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 -17 -8 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -15 -9 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -6 -16 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -6 11 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -5 4 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 -5 11 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -4 -4 201 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 -3 -5 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -3 10 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -2 -4 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -19 -13 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -19 -13 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -16 201 -18 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -18 -16 202 -18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -17 -17 201 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -17 -17 202 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 -17 -9 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 -17 -9 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -16 -18 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -16 -12 201 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 -16 -12 202 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -15 -19 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -14 -16 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -14 -16 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -8 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -8 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -7 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -5 10 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -5 10 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -4 4 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -4 4 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -4 10 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -4 10 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 -3 9 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 9 202 -3 9 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 -2 -3 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 -2 -3 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -2 8 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 -2 8 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -18 -13 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 -18 -13 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -17 -16 202 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -16 203 -17 -16 203 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -17 -12 202 -17 minecraft:dirt
execute if score #zs room matches 4 run fill -12 203 -17 -12 203 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -16 -17 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -17 203 -16 -17 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -16 -15 202 -16 minecraft:dirt
execute if score #zs room matches 4 run fill -15 203 -16 -15 203 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -15 -18 202 -9 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -15 -18 203 -9 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -14 -19 202 -10 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -14 -19 203 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 -4 8 202 -3 minecraft:dirt
execute if score #zs room matches 4 run fill 5 203 -4 8 203 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 -3 4 202 -2 minecraft:dirt
execute if score #zs room matches 4 run fill -2 203 -3 4 203 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 -17 11 206 -16 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 10 207 -17 11 207 -16 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -19 -7 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill -9 208 -19 -7 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -19 5 207 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 4 run fill 3 208 -19 5 208 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 -19 -10 207 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -12 208 -19 -10 208 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 -19 2 207 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 2 208 -19 2 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 -19 7 207 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 6 208 -19 7 208 -17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 -18 -7 207 -18 minecraft:stone_bricks
execute if score #zs room matches 4 run fill -9 208 -18 -7 208 -18 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 -18 5 207 -17 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 208 -18 5 208 -17 minecraft:podzol
execute if score #zs room matches 4 positioned -7 201 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 12 201 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -3 201 -19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -16 204 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 8 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -2 202 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 11 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 17 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -13 201 -6 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -5 202 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -5 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -12 201 -9 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -17 201 -4 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 18 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 16 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -14 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -12 202 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -15 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 13 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 9 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 14 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 run setblock -12 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -11 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -10 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -10 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -9 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -8 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock -7 209 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock -7 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 2 209 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 3 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 5 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 6 209 -19 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 6 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 7 209 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 208 -17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 10 208 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 11 208 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 11 208 -16 minecraft:short_grass keep
return 5
