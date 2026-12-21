# 구역 건설 (normal17_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 14 -12 200 17 minecraft:packed_mud
execute if score #zs room matches 2 run fill -7 200 14 -6 200 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 200 10 -14 200 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 200 16 -11 200 18 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 209 14 -20 210 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 3 -20 204 3 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 7 -20 206 7 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 14 -1 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill -1 204 12 -1 205 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 3 -1 207 4 minecraft:andesite
execute if score #zs room matches 2 run fill -1 208 3 -1 210 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 206 0 -3 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 202 0 -8 202 0 minecraft:calcite
execute if score #zs room matches 2 run fill -6 201 0 -6 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -16 210 0 -15 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 205 0 -3 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill -11 210 19 -11 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -18 207 19 -14 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 19 -17 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -19 201 1 -19 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 1 -10 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 5 -11 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 6 -15 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -2 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 17 -5 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 1 -12 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 1 -12 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 3 -17 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 3 -17 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 3 -12 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 3 -12 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 5 -15 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 5 -15 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -2 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 17 -2 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 18 -4 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 18 -4 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 18 -2 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 18 -2 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 3 -15 207 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -15 208 3 -15 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 3 -16 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -16 208 3 -16 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 4 -15 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -15 208 4 -15 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 14 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -3 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 203 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 203 2 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -17 203 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -4 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 203 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -16 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -16 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -15 209 3 minecraft:cherry_leaves[persistent=true] keep
return 3
