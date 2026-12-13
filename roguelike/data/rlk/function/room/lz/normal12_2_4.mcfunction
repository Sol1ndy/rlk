# 구역 건설 (normal12_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -5 -12 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 200 -13 -11 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 208 -8 -20 210 -5 minecraft:calcite
execute if score #zs room matches 2 run fill -20 202 -18 -20 202 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -15 -20 210 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -7 -20 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -9 -20 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -18 -1 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -11 -1 210 -11 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -1 210 -18 -1 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 205 -20 -6 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -7 201 -20 -7 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -2 201 -20 -2 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 209 -20 -20 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 209 -1 -9 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -16 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -18 -15 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -15 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -11 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -19 -11 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -18 -11 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -18 -11 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 -17 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 186 -20 -1 199 -16 minecraft:stone
execute if score #zs room matches 3 run fill -7 186 -19 -2 186 -17 minecraft:dirt
execute if score #zs room matches 3 run fill -7 187 -19 -2 188 -17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -7 189 -19 -2 201 -17 minecraft:air
execute if score #zs room matches 3 positioned -2 201 -12 run function rlk:room/prop/i_wall_z
execute if score #zs room matches 3 positioned -8 201 -17 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 3 positioned -2 201 -2 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned -15 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned -6 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -17 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -13 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -6 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -13 202 -15 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -19 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -16 201 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -13 203 -17 run function rlk:room/prop/i_grass
return 4
