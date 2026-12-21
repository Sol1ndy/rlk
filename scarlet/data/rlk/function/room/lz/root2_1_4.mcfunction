# 구역 건설 (root2_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -10 200 -9 -6 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -10 200 15 -8 200 17 minecraft:gravel
execute if score #zs room matches 3 run fill -15 200 4 -12 200 5 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -11 200 8 -7 200 10 minecraft:packed_mud
execute if score #zs room matches 3 run fill -3 200 -3 -2 200 0 minecraft:gravel
execute if score #zs room matches 3 run fill -10 200 -11 -8 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 210 -16 -20 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 209 -15 -20 210 -13 minecraft:andesite
execute if score #zs room matches 3 run fill -20 202 -12 -20 202 -12 minecraft:moss_block
execute if score #zs room matches 3 run fill -20 203 -15 -20 206 -13 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -6 -20 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 209 -3 -1 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -1 202 -4 -1 205 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -1 201 -13 -1 210 -13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -1 210 -10 -1 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -6 209 -20 -3 210 -20 minecraft:calcite
execute if score #zs room matches 3 run fill -18 201 -20 -18 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 3 run fill -16 207 -20 -14 209 -20 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 210 -20 -16 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -20 207 13 -20 208 18 minecraft:andesite
execute if score #zs room matches 3 run fill -20 201 6 -20 203 11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 204 7 -20 205 7 minecraft:tuff
execute if score #zs room matches 3 run fill -1 202 5 -1 204 7 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 203 15 -1 206 19 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 10 -1 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 205 5 -1 206 9 minecraft:tuff
execute if score #zs room matches 4 run fill -19 207 19 -16 209 19 minecraft:moss_block
execute if score #zs room matches 4 run fill -17 210 19 -17 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -19 207 19 -18 208 19 minecraft:andesite
execute if score #zs room matches 4 run fill -17 202 19 -15 205 19 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 19 -15 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -9 210 19 -4 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -13 -15 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -11 -16 201 -11 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 -6 -13 201 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -5 -14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -4 -15 201 -3 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -3 -17 201 -2 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 5 -2 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 6 -4 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 6 -2 201 6 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 7 -6 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 12 -17 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 13 -16 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 15 -15 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 16 -4 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 16 -2 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 17 -3 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 18 -16 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -19 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -18 -18 201 -15 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -18 -18 202 -15 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -13 -19 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -12 -18 201 -12 minecraft:dirt
execute if score #zs room matches 4 run fill -18 202 -12 -18 202 -12 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -10 -17 201 -4 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 -10 -17 202 -4 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 -9 -16 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 -9 -16 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 -6 -15 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 6 -3 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 6 -3 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 7 -4 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 7 -4 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 7 -2 201 7 minecraft:dirt
execute if score #zs room matches 4 run fill -2 202 7 -2 202 7 minecraft:podzol
execute if score #zs room matches 4 run fill -5 201 8 -5 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -5 202 8 -5 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 13 -18 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 13 -18 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -17 201 14 -17 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill -17 202 14 -17 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -6 202 14 -6 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -16 201 15 -16 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -16 202 15 -16 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:dirt
execute if score #zs room matches 4 run fill -4 202 15 -2 202 15 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 16 -3 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 16 -3 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 -18 -19 202 -14 minecraft:dirt
execute if score #zs room matches 4 run fill -19 203 -18 -19 203 -14 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 -14 -18 202 -13 minecraft:dirt
execute if score #zs room matches 4 run fill -18 203 -14 -18 203 -13 minecraft:podzol
execute if score #zs room matches 4 run fill -4 201 8 -2 202 14 minecraft:dirt
execute if score #zs room matches 4 run fill -4 203 8 -2 203 14 minecraft:podzol
execute if score #zs room matches 4 positioned -5 201 -4 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 4 positioned -6 203 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -14 201 14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -17 202 -11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -12 201 -5 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned -5 203 7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned -2 202 6 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -2 204 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -10 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -13 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -8 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -15 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -2 201 -7 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -6 202 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -10 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned -7 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -6 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned -11 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -7 201 0 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -18 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned -9 201 -2 run function rlk:room/prop/i_petal
return 5
