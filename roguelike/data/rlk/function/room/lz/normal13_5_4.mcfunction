# 구역 건설 (normal13_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -5 -5 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -19 -20 210 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -12 -20 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -20 203 -6 -20 203 -6 minecraft:calcite
execute if score #zs room matches 2 run fill -1 204 -19 -1 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 -9 -1 205 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -13 -1 203 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -10 -1 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 -14 -1 207 -9 minecraft:calcite
execute if score #zs room matches 2 run fill -16 209 -20 -13 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 201 -20 -8 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -5 206 -20 -2 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -10 203 -1 -10 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -11 209 -1 -11 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 207 -1 -6 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -18 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -9 -15 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -4 -19 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -4 -14 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -2 -16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -8 -18 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -8 -18 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -7 -19 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -7 -19 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -7 -16 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -2 -8 206 -2 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -11 207 -2 -8 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -8 -16 207 -8 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 208 -8 -16 208 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -9 -16 207 -9 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -17 208 -9 -16 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 -5 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned -8 201 -5 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned -19 201 -16 run function rlk:room/prop/i_torii_z
execute if score #zs room matches 2 positioned -16 203 -5 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -17 201 -14 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -7 201 -11 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -9 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -2 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 202 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -12 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -14 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -6 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -17 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 209 -8 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 209 -9 minecraft:cherry_leaves[persistent=true] keep
return 3
