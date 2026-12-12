# 구역 건설 (normal16_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 210 4 -20 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 16 -20 210 16 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 8 -20 206 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 14 -20 210 14 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 201 8 -1 203 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 4 -1 210 4 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 8 -1 210 10 minecraft:calcite
execute if score #zs room matches 2 run fill -7 201 0 -6 202 0 minecraft:andesite
execute if score #zs room matches 2 run fill -3 202 0 -2 204 0 minecraft:tuff
execute if score #zs room matches 2 run fill -18 210 0 -15 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 202 0 -13 202 0 minecraft:andesite
execute if score #zs room matches 2 run fill -18 207 19 -14 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill -2 202 19 -2 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill -9 202 19 -7 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 19 -1 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -10 201 1 -3 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 2 -11 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 1 -15 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 1 -15 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 2 -17 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 2 -17 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -17 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 1 -17 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 1 -11 207 1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 208 1 -11 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 1 -13 207 1 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -14 208 1 -13 208 1 minecraft:podzol
execute if score #zs room matches 2 positioned -10 202 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -9 202 3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -3 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -5 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -14 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -4 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -6 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 202 1 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -19 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -12 209 1 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -11 209 1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -7 201 15 run function rlk:room/prop/i_sakura_big
execute if score #zs room matches 3 positioned -9 201 16 run function rlk:room/prop/i_sakura
return 3
