# 구역 건설 (normal10_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -9 -10 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -16 200 -9 -15 200 -7 minecraft:gravel
execute if score #zs room matches 2 run fill -12 200 -9 -11 200 -6 minecraft:gravel
execute if score #zs room matches 2 run fill -17 200 -9 -14 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill -20 203 -3 -20 205 -3 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 -14 -20 210 -13 minecraft:calcite
execute if score #zs room matches 2 run fill -20 207 -4 -20 209 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -3 -20 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -3 -20 210 -2 minecraft:calcite
execute if score #zs room matches 2 run fill -1 206 -9 -1 206 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -4 -1 207 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -1 204 -13 -1 205 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 -19 -1 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 -19 -1 208 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 202 -20 -8 202 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -14 206 -20 -9 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 207 -20 -8 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 201 -20 -10 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -11 201 -1 -11 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -6 209 -1 -3 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 206 -1 -17 207 -1 minecraft:calcite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -12 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -18 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -15 -12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -4 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -14 -15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -11 -19 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -2 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -5 -4 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -13 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -19 -13 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -18 -13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -18 -13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 -17 -12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -16 -14 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -16 -14 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -14 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -13 -19 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -13 -19 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -12 -17 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -12 -17 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -19 -16 202 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -19 -16 203 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -18 -19 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -18 -19 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -18 -15 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -15 203 -18 -15 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -14 203 -17 -14 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -14 -17 202 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -14 -17 203 -13 minecraft:podzol
execute if score #zs room matches 2 positioned -7 201 -17 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned -4 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 202 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -18 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -15 202 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -14 201 -7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -17 204 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 202 -15 run function rlk:room/prop/i_grass
return 3
