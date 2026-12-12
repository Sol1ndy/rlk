# 구역 건설 (normal14_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -14 -16 200 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 200 -8 -17 200 -5 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 206 -19 -20 209 -15 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -14 -20 208 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -20 206 -19 -20 209 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -20 203 -6 -20 206 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -18 -20 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -19 -1 207 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -7 -1 205 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -18 -1 210 -18 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 208 -13 -1 210 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 -20 -1 210 -18 minecraft:moss_block
execute if score #zs room matches 2 run fill -7 207 -20 -5 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -20 -7 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -11 209 -20 -10 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 208 -20 -9 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 210 -20 -16 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -14 205 -20 -14 208 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -17 205 -1 -14 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -11 205 -1 -8 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 207 -1 -7 207 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -5 -7 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -4 -9 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -4 -7 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -4 -7 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -3 -9 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -3 -9 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -2 -4 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -2 -4 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -3 -14 206 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -17 207 -3 -14 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -20 186 -20 -16 199 -8 minecraft:stone
execute if score #zs room matches 3 run fill -19 186 -19 -17 186 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -19 187 -19 -17 188 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 189 -19 -17 201 -9 minecraft:air
execute if score #zs room matches 3 positioned -9 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned -7 201 -16 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 3 positioned -8 201 -19 run function rlk:room/prop/i_rock
execute if score #zs room matches 3 positioned -17 201 -6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned -11 201 -17 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -9 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -19 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -8 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -2 201 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -2 201 -13 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -4 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -9 202 -2 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 run setblock -17 208 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -16 208 -3 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -16 208 -2 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -14 208 -3 minecraft:cherry_leaves[persistent=true] keep
return 4
