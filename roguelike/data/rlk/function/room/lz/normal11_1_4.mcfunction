# 구역 건설 (normal11_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -14 -9 200 -12 minecraft:packed_mud
execute if score #zs room matches 2 run fill -15 200 -14 -13 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -13 200 -12 -9 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -17 -20 208 -12 minecraft:calcite
execute if score #zs room matches 2 run fill -20 203 -10 -20 204 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -19 -20 210 -19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 206 -18 -20 206 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 -9 -1 209 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -18 -1 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 206 -18 -1 206 -17 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -20 -20 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -8 210 -20 -6 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 201 -20 -8 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -8 209 -20 -3 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 206 -20 -14 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 210 -20 -5 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 -1 -19 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -19 201 -1 -19 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -11 210 -1 -11 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 205 -1 -15 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -19 202 -14 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -16 202 -13 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -6 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -10 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -2 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -12 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -12 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -10 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -19 209 -8 minecraft:short_grass keep
return 3
