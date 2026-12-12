# 구역 건설 (normal6_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -8 -5 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -10 200 -5 -6 200 -2 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 210 -12 -20 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -9 -20 210 -9 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -18 -20 210 -14 minecraft:stone
execute if score #zs room matches 2 run fill -1 202 -14 -1 204 -13 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -10 minecraft:stone
execute if score #zs room matches 2 run fill -1 205 -20 -1 206 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -14 -1 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -5 -1 208 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -5 -1 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 201 -20 -10 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -8 201 -20 -5 201 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -6 203 -20 -2 206 -20 minecraft:stone
execute if score #zs room matches 2 run fill -14 202 -20 -10 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 209 -1 -7 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 209 -1 -8 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 201 -1 -3 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -15 203 -1 -11 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -15 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -15 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -19 -17 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -19 -17 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -19 -11 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -11 202 -19 -11 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -16 -16 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -16 -16 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -16 -12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 -16 -12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -19 -12 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -16 203 -19 -12 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -17 -15 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -16 203 -17 -15 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -17 -12 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -12 203 -17 -12 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -16 -15 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -15 203 -16 -15 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -14 -18 206 -13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 207 -14 -18 207 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -12 -18 206 -12 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 -12 -18 207 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -16 -13 207 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 208 -16 -13 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -13 207 -17 minecraft:stone
execute if score #zs room matches 2 run fill -14 208 -17 -13 208 -17 minecraft:podzol
execute if score #zs room matches 2 positioned -17 201 -9 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 2 positioned -7 201 -19 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -3 201 -2 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -19 201 -6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -18 202 -16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -12 201 -9 run function rlk:room/prop/f_grass
return 3
