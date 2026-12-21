# 구역 건설 (normal22_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 7 -15 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 200 5 -14 200 8 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 200 8 -6 200 9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 8 -20 210 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 204 13 -20 204 16 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 14 -20 210 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 16 -20 210 16 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 204 2 -20 207 2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 16 -1 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 4 -1 203 4 minecraft:calcite
execute if score #zs room matches 2 run fill -1 206 12 -1 206 12 minecraft:calcite
execute if score #zs room matches 2 run fill -1 210 9 -1 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 1 -1 206 4 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 10 -1 210 15 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 0 -15 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 207 0 -8 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill -18 206 0 -14 206 0 minecraft:calcite
execute if score #zs room matches 2 run fill -8 209 0 -4 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 209 19 -9 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 201 19 -6 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 207 19 -20 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill -13 209 19 -8 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 19 -18 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 5 -2 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 6 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 14 -2 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 7 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 7 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -4 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -4 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 15 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 15 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 17 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -5 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 16 -5 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 17 -6 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -10 203 17 -6 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -4 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 17 -4 203 18 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 9 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 2 positioned -4 201 1 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned -5 202 9 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -12 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -8 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 202 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -2 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -8 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -14 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 203 11 run function rlk:room/prop/i_grass
return 3
