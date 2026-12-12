# 구역 건설 (normal25_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -3 200 17 -2 200 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 5 -20 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 10 -20 204 11 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 9 -20 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 13 -20 205 17 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 17 -1 210 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 3 -1 210 3 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 204 16 -1 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 6 -1 210 6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 210 0 -1 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 15 -1 209 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 205 0 -15 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 210 0 -13 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 0 -19 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill -7 209 19 -6 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 19 -10 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 204 19 -9 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -11 208 19 -7 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 11 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned -15 201 13 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -9 203 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -4 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -6 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -2 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 202 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 4 minecraft:cherry_leaves[persistent=true] keep
return 3
