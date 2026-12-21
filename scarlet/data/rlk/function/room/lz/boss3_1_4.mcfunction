# 구역 건설 (boss3_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -14 -3 200 -12 minecraft:gravel
execute if score #zs room matches 2 run fill -11 200 -5 -7 200 -2 minecraft:gravel
execute if score #zs room matches 2 run fill -20 201 -17 -20 210 -17 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 202 -11 -20 203 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -20 202 -17 -20 204 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 -6 -20 204 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -5 -20 210 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -6 -1 205 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -15 -1 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -11 -1 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 -15 -1 207 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 -11 -1 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 206 -20 -6 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -16 206 -20 -12 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 210 -20 -15 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 210 -20 -13 210 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -4 204 -20 -1 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 210 -1 -9 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -17 208 -1 -17 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -3 209 -1 -2 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 210 -1 -14 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 201 -1 -13 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -14 202 -16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -8 201 -15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -15 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -13 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -10 201 -10 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -9 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -18 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -17 203 -14 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -13 201 -2 run function rlk:room/prop/i_grass
return 3
