# 구역 건설 (normal18_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 1 -9 200 4 minecraft:gravel
execute if score #zs room matches 2 run fill -19 200 2 -15 200 3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 7 -16 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill -20 204 10 -20 206 13 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 15 -20 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 1 -20 210 3 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 14 -20 207 18 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 15 -1 201 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 2 -1 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 12 -1 205 17 minecraft:andesite
execute if score #zs room matches 2 run fill -1 204 13 -1 207 16 minecraft:calcite
execute if score #zs room matches 2 run fill -1 206 10 -1 209 13 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 9 -1 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 209 0 -6 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 201 0 -10 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -13 210 0 -11 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 202 0 -13 202 0 minecraft:calcite
execute if score #zs room matches 2 run fill -10 209 19 -8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 19 -2 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -3 203 19 -2 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill -12 206 19 -9 206 19 minecraft:calcite
execute if score #zs room matches 2 run fill -12 201 19 -12 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -19 201 8 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -17 203 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -17 201 6 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 2 positioned -9 201 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -15 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -12 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 202 14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -2 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -9 201 10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -5 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 8 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 11 run function rlk:room/prop/i_grass
return 3
