# 구역 건설 (normal19_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -10 -7 200 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 200 -14 -9 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 -18 -20 210 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 201 -6 -20 202 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 202 -4 -20 204 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -1 -20 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -5 -20 210 -5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -8 -1 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 -12 -1 208 -10 minecraft:calcite
execute if score #zs room matches 2 run fill -1 202 -1 -1 204 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -1 209 -6 -1 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 -20 -3 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 210 -20 -15 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 207 -20 -12 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -13 204 -20 -11 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -17 210 -20 -13 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 201 -20 -18 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -10 201 -1 -10 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -8 204 -1 -4 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 201 -1 -1 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 210 -1 -13 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -8 201 -19 -2 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -17 -2 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -2 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -13 -2 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -10 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -9 -4 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -8 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -9 -2 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -9 -2 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -8 -3 201 -8 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -8 -3 202 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -7 -4 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -7 -4 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -3 -2 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -8 -2 202 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -2 203 -8 -2 203 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -7 -3 202 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -3 203 -7 -3 203 -7 minecraft:podzol
execute if score #zs room matches 2 positioned -14 201 -16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -2 201 -11 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -14 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -7 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -5 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -17 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -3 202 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -12 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -10 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -9 201 -2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -8 201 -5 run function rlk:room/prop/i_petal
return 3
