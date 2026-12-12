# 구역 건설 (first2_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -53 200 -3 -50 200 -2 minecraft:gravel
execute if score #zs room matches 2 run fill -60 201 -20 -60 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -60 209 -7 -60 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 204 -16 -60 206 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 210 -8 -60 210 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -41 209 -6 -41 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -15 -41 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 208 -8 -41 210 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -41 202 -8 -41 202 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -41 206 -9 -41 208 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -41 207 -15 -41 208 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -51 203 -20 -46 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -54 206 -20 -52 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 205 -20 -56 205 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -48 208 -20 -44 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -45 204 -20 -41 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -44 208 -1 -41 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -55 207 -1 -51 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -58 207 -1 -56 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -50 209 -1 -47 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -48 201 -1 -48 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -47 210 -1 -42 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -56 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -18 -55 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -17 -56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -17 -54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -53 201 -15 -53 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -14 -56 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -13 -58 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -10 -59 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -7 -42 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -5 -44 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -17 -57 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -17 -57 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -16 -56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -16 -56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -14 -58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -13 -59 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -13 -59 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -5 -42 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -5 -42 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -18 -42 206 -18 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -44 207 -18 -42 207 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 206 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -44 207 -19 -42 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -57 201 -2 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -56 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -57 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -44 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -49 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -44 202 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -49 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -58 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -53 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -58 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -47 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -44 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -43 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -42 208 -18 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -49 201 -16 run function rlk:room/prop/i_sakura_big
return 3
