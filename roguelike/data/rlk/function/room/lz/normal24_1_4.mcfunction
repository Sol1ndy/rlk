# 구역 건설 (normal24_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -18 -15 200 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 200 -8 -18 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 203 -15 -20 203 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -15 -20 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 -19 -20 210 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -20 205 -14 -20 208 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 -12 -1 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -18 -1 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 -19 -1 209 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -18 -1 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -13 -1 206 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 201 -20 -10 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 203 -20 -4 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 -20 -18 204 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -16 210 -20 -13 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 205 -20 -16 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -5 203 -1 -2 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -13 203 -1 -10 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 207 -1 -7 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 204 -1 -15 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 -1 -17 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -18 -3 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -17 -7 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -17 -2 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -16 -10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -5 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -15 206 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -15 207 -19 -15 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -19 -16 206 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -17 207 -19 -16 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -17 -5 207 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -6 208 -17 -5 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 -4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -4 202 -9 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -5 202 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -17 201 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -13 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 202 -16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -19 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -17 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -15 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 209 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -5 209 -17 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 209 -16 minecraft:short_grass keep
return 3
