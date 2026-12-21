# 구역 건설 (normal5_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -5 -8 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -11 200 -8 -10 200 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 -7 -20 205 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -9 -20 209 -9 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -13 -20 203 -11 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -8 -20 210 -8 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 210 -10 -1 210 -6 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -20 -1 207 -15 minecraft:stone
execute if score #zs room matches 2 run fill -6 207 -20 -4 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -13 202 -20 -9 203 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -10 207 -20 -9 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 203 -1 -12 206 -1 minecraft:stone
execute if score #zs room matches 2 run fill -12 210 -1 -10 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 208 -1 -2 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 210 -1 -17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 201 -1 -8 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -7 201 -3 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -19 201 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -5 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -2 203 -19 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -17 202 -4 run function rlk:room/prop/f_moss
return 3
