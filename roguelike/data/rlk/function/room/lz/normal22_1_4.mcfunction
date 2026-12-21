# 구역 건설 (normal22_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -11 -7 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -11 200 -9 -7 200 -8 minecraft:packed_mud
execute if score #zs room matches 2 run fill -9 200 -18 -6 200 -15 minecraft:gravel
execute if score #zs room matches 2 run fill -20 201 -18 -20 203 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -13 -20 209 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -20 206 -17 -20 206 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -9 -1 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -8 -1 206 -8 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -7 -1 210 -5 minecraft:calcite
execute if score #zs room matches 2 run fill -1 204 -11 -1 206 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 -2 -1 209 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -20 -10 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -14 201 -20 -14 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -16 201 -20 -16 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -4 209 -1 -2 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 210 -1 -16 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 205 -1 -1 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -1 -8 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -14 209 -1 -9 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -12 -3 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -11 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -3 -2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -10 -3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -10 -3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -9 -2 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -9 -2 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -6 -2 207 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -2 208 -6 -2 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -4 -2 207 -4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -2 208 -4 -2 208 -4 minecraft:podzol
execute if score #zs room matches 2 positioned -5 202 -8 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -5 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -16 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -3 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -2 209 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -2 209 -4 minecraft:cherry_leaves[persistent=true] keep
return 3
