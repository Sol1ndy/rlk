# 구역 건설 (first8_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -10 -9 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill -15 200 -7 -11 200 -5 minecraft:packed_mud
execute if score #zs room matches 2 run fill -13 200 -14 -11 200 -12 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 201 -7 -20 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 203 -8 -20 203 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -20 206 -10 -20 206 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -5 -20 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -16 -20 205 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -9 -1 210 -9 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 205 -13 -1 206 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -1 208 -16 -1 210 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -11 -1 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 209 -20 -8 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 209 -20 -18 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 203 -20 -16 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -17 202 -20 -17 204 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -19 202 -20 -18 202 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 201 -1 -8 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -4 203 -1 -3 203 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -15 209 -1 -13 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 210 -1 -15 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -9 210 -1 -6 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -13 -15 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -12 -15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -15 -18 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -15 -18 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -13 -17 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -12 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -12 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -11 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -11 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -15 -19 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -15 -19 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -13 -18 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -13 -18 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -12 -17 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -17 203 -12 -17 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 206 -6 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 207 -7 -16 207 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -3 -5 206 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -8 207 -3 -5 207 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -2 201 -10 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -9 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -6 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -19 203 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -9 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -14 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -15 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -17 208 -7 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -16 208 -7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 208 -6 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 208 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -6 208 -3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 208 -2 minecraft:cherry_leaves[persistent=true] keep
return 3
