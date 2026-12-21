# 구역 건설 (normal13_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -46 -13 200 -43 minecraft:gravel
execute if score #zs room matches 2 run fill -15 200 -56 -12 200 -55 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 -59 -20 210 -58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -57 -20 210 -57 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 201 -50 -20 210 -50 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 204 -59 -20 205 -56 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -56 -20 210 -56 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 208 -59 -1 210 -54 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -56 -1 207 -56 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -58 -1 205 -54 minecraft:andesite
execute if score #zs room matches 2 run fill -8 209 -60 -6 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 201 -60 -14 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -18 210 -60 -15 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 209 -60 -8 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 202 -60 -1 205 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -10 207 -41 -5 207 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -9 210 -41 -6 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 201 -41 -3 203 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -14 209 -41 -11 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 203 -41 -11 204 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 203 -41 -12 204 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -9 205 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 206 -59 -9 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -13 205 -58 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 206 -58 -13 206 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -59 -13 205 -59 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -14 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -58 -9 205 -58 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -12 206 -58 -9 206 -58 minecraft:podzol
execute if score #zs room matches 2 positioned -4 201 -59 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -2 201 -56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -19 202 -49 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -12 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -4 201 -44 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -11 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -56 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -15 201 -48 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -14 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 207 -58 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -11 207 -59 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 207 -59 minecraft:short_grass keep
return 3
