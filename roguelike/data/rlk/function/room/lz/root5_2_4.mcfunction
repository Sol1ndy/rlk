# 구역 건설 (root5_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 25 -7 200 27 minecraft:packed_mud
execute if score #zs room matches 2 run fill -7 200 27 -6 200 30 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 209 34 -20 209 37 minecraft:andesite
execute if score #zs room matches 2 run fill -20 204 35 -20 206 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 27 -20 205 31 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 37 -20 201 39 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 20 -20 210 21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 23 -1 208 26 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 35 -1 210 36 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 22 -1 210 26 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 33 -1 205 34 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 31 -1 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 33 -1 209 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 202 20 -3 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 209 20 -14 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 209 20 -13 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 204 39 -14 207 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 203 39 -14 205 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 205 39 -3 208 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 2 run fill -4 201 21 -3 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 22 -2 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 23 -4 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 26 -5 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 26 -3 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 27 -2 201 30 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 23 -2 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 23 -2 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 26 -2 201 26 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 26 -2 202 26 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 38 -12 206 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 207 38 -12 207 38 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 37 -12 206 37 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -15 207 37 -12 207 37 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 38 -13 206 38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -15 207 38 -13 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 35 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned -17 201 26 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -2 203 24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -10 201 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -4 201 37 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -12 201 31 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -16 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -3 201 33 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -14 208 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 208 37 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 208 38 minecraft:short_grass keep
return 3
