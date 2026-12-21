# 구역 건설 (normal24_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 -15 -26 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -24 200 -12 -23 200 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -3 -40 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 -11 -40 204 -11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 205 -15 -40 205 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 -16 -40 210 -16 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 204 -5 -40 206 -5 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -15 -40 210 -15 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 210 -14 -21 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -11 -21 202 -6 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -12 -21 201 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -4 -21 210 -4 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 206 -16 -21 208 -13 minecraft:stone
execute if score #zs room matches 2 run fill -32 210 -20 -29 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 210 -20 -36 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -32 207 -20 -27 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -28 202 -1 -28 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 201 -1 -34 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -27 201 -1 -27 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -27 209 -1 -24 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -37 201 -19 -37 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -36 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -8 -36 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -19 -38 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -15 -37 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -15 -37 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -38 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -13 -38 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -9 -38 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -9 -38 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -19 -39 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -39 203 -19 -39 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -15 -38 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 -15 -38 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -6 -39 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 208 -6 -39 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -9 -39 207 -7 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -9 -39 208 -7 minecraft:podzol
execute if score #zs room matches 2 positioned -39 203 -12 run function rlk:room/prop/f_log_x
execute if score #zs room matches 2 positioned -34 201 -16 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -39 201 -2 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -25 201 -3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -31 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -24 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -26 201 -9 run function rlk:room/prop/f_moss
return 3
