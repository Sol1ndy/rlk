# 구역 건설 (normal21_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -49 -9 200 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 200 -48 -3 200 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 200 -53 -12 200 -51 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 201 -48 -20 210 -48 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 208 -47 -20 210 -43 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -54 -20 210 -49 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 -45 -20 210 -42 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -49 -1 210 -49 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 210 -52 -1 210 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -44 -1 210 -44 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -9 201 -60 -4 202 -60 minecraft:andesite
execute if score #zs room matches 2 run fill -8 209 -60 -4 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 209 -41 -5 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 210 -41 -7 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 210 -41 -6 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 208 -41 -3 208 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 positioned -6 201 -57 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -12 201 -56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -5 201 -54 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -2 201 -53 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned -14 201 -55 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -9 201 -56 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -2 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 -56 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -4 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -58 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -11 201 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 -50 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -13 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -9 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 207 -59 minecraft:short_grass keep
return 3
