# 구역 건설 (first2_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -4 200 10 -2 200 11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -9 200 5 -7 200 8 minecraft:packed_mud
execute if score #zs room matches 2 run fill -12 200 9 -9 200 12 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 207 6 -20 207 6 minecraft:calcite
execute if score #zs room matches 2 run fill -20 205 5 -20 205 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 207 4 -20 207 5 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 11 -20 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 13 -20 206 18 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 13 -1 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 15 -1 210 16 minecraft:tuff
execute if score #zs room matches 2 run fill -1 205 6 -1 207 6 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 6 -1 210 6 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 9 -1 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 17 -1 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 204 0 -13 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill -14 207 0 -12 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -4 209 0 -2 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 204 0 -14 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 201 19 -19 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 206 19 -4 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 209 19 -13 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -14 208 19 -12 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 12 -3 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 13 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 14 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -15 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 16 -9 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 17 -15 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 17 -2 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 17 -6 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -7 202 17 -6 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 18 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 18 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -18 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -13 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 201 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 202 16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -17 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -13 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -19 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 209 4 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 3 minecraft:short_grass keep
return 3
