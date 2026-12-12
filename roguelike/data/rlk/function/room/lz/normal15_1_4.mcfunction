# 구역 건설 (normal15_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -12 -7 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill -9 200 -15 -8 200 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -8 -20 202 -3 minecraft:calcite
execute if score #zs room matches 2 run fill -20 202 -14 -20 205 -14 minecraft:calcite
execute if score #zs room matches 2 run fill -20 205 -15 -20 208 -13 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 -4 -1 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -15 -1 210 -15 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 209 -9 -1 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -6 -1 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -6 210 -20 -3 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 202 -20 -7 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 204 -20 -17 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -12 201 -1 -12 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -11 205 -1 -8 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -13 201 -1 -13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -3 -18 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 -5 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned -3 201 -9 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -18 202 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -16 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -19 201 -15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -3 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -10 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 -10 run function rlk:room/prop/i_petal
return 3
