# 구역 건설 (normal4_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 -17 -5 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -11 200 -12 -8 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill -7 200 -12 -3 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -13 -20 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -20 -20 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 204 -8 -20 205 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 -10 -1 210 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 -4 -1 210 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -13 -1 210 -8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -5 -1 207 -5 minecraft:calcite
execute if score #zs room matches 2 run fill -10 210 -20 -5 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 208 -20 -17 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -5 205 -20 -2 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -4 209 -20 -1 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -20 -16 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -14 201 -1 -14 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -5 207 -1 -3 208 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -10 207 -1 -6 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -7 206 -1 -3 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -6 203 -1 -6 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -16 210 -1 -12 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -5 -7 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -7 202 -2 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -8 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -15 201 -19 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -12 201 -17 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -11 201 -15 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -14 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -8 201 -6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -5 202 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -14 201 -17 run function rlk:room/prop/i_petal
return 3
