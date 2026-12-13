# 구역 건설 (first0_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 13 -7 200 16 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -15 200 1 -14 200 2 minecraft:packed_mud
execute if score #zs room matches 2 run fill -19 200 1 -17 200 2 minecraft:packed_mud
execute if score #zs room matches 2 run fill -20 210 6 -20 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 17 -20 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 16 -20 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 0 -20 205 3 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 3 -1 207 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 3 -1 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 14 -1 208 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 209 0 -14 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 210 0 -10 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 0 -5 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -19 208 0 -14 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 206 0 -3 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill -2 201 0 -2 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 202 19 -1 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -3 208 19 -1 208 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 209 19 -11 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 209 19 -5 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 201 19 -10 201 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -17 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -12 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -19 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 6 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 14 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 15 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 16 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 16 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -17 208 14 -16 208 15 minecraft:podzol
execute if score #zs room matches 2 positioned -15 202 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -9 201 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -2 201 15 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -15 202 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 202 12 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -11 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 202 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 203 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -11 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -3 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -17 209 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 209 14 minecraft:cherry_leaves[persistent=true] keep
return 3
