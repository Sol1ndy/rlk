# 구역 건설 (normal24_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -12 -13 200 -10 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -8 200 -11 -6 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 205 -20 -20 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -20 204 -15 -20 205 -10 minecraft:stone
execute if score #zs room matches 2 run fill -20 204 -11 -20 204 -8 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -8 -20 210 -8 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 208 -16 -20 209 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -19 -1 205 -14 minecraft:stone
execute if score #zs room matches 2 run fill -1 202 -6 -1 202 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -11 -1 207 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 209 -20 -10 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 210 -20 -17 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 205 -20 -11 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 209 -1 -12 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 201 -1 -16 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -7 201 -1 -7 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -18 -3 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -17 -7 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -17 -2 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -16 -10 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -5 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -15 206 -19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -15 207 -19 -15 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -19 -16 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -17 207 -19 -16 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -17 -5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -17 -5 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -3 202 -9 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -18 201 -17 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -8 201 -19 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -2 202 -13 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -16 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -12 201 -14 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -16 201 -7 run function rlk:room/prop/f_moss
return 3
