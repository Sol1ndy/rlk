# 구역 건설 (first1_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -58 -10 200 -56 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 207 -57 -20 207 -57 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -48 -20 210 -48 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 209 -51 -20 210 -48 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 -59 -20 207 -58 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -54 -20 207 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 208 -60 -1 209 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 -55 -1 209 -50 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -54 -1 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 -52 -1 207 -47 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -47 -1 210 -46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 202 -60 -13 205 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 203 -60 -9 204 -60 minecraft:andesite
execute if score #zs room matches 2 run fill -15 209 -60 -12 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 201 -60 -11 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -15 210 -41 -14 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 -41 -18 205 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 204 -41 -9 204 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -13 209 -41 -13 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -59 -9 201 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -56 -8 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -55 -6 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -54 -2 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -45 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -44 -19 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -59 -8 201 -57 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -59 -8 202 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -58 -7 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 -58 -7 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -56 -2 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -56 -2 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -55 -4 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -55 -4 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -59 -2 202 -59 minecraft:dirt
execute if score #zs room matches 2 run fill -7 203 -59 -2 203 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -58 -2 202 -58 minecraft:dirt
execute if score #zs room matches 2 run fill -6 203 -58 -2 203 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -57 -2 202 -57 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -57 -2 203 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -56 -4 202 -56 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -56 -4 203 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -56 -5 207 -56 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -6 208 -56 -5 208 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -57 -5 207 -57 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -6 208 -57 -5 208 -57 minecraft:podzol
execute if score #zs room matches 2 positioned -12 201 -55 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -10 201 -53 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -10 201 -59 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -10 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -54 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -7 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -6 209 -57 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -6 209 -56 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 209 -57 minecraft:cherry_leaves[persistent=true] keep
return 3
