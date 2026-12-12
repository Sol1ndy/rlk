# 구역 건설 (normal8_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -14 -10 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -10 200 -14 -6 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -11 200 -5 -9 200 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 200 -5 -6 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 207 -20 -20 210 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 207 -8 -20 210 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -14 -20 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -3 -1 210 -3 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 207 -12 -1 210 -12 minecraft:calcite
execute if score #zs room matches 2 run fill -1 208 -5 -1 210 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -14 -1 204 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -14 -1 210 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -12 209 -20 -11 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 210 -20 -14 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -20 -4 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 208 -1 -10 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -15 210 -1 -14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -1 -18 210 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -16 209 -1 -16 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -7 207 -1 -2 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 203 -1 -8 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -18 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -17 -16 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -12 -18 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -17 -18 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -17 -18 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -16 -17 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -16 -17 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 207 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 208 -7 -16 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -3 -13 207 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -15 208 -3 -13 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -16 201 -11 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -8 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -12 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -7 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -16 209 -7 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -16 209 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -15 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -14 209 -3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -14 209 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -13 209 -2 minecraft:cherry_leaves[persistent=true] keep
return 3
