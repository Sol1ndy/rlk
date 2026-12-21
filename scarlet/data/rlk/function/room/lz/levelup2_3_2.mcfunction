# 구역 건설 (levelup2_3, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 208 -27 -20 209 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -35 -20 206 -34 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 201 -27 -20 210 -27 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 203 -39 -1 203 -37 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 205 -32 -1 207 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 208 -22 -1 208 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -33 -1 204 -28 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 201 -40 -7 201 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -2 207 -40 -1 207 -40 minecraft:stone
execute if score #zs room matches 2 run fill -7 202 -40 -4 202 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 210 -40 -8 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 210 -40 -6 210 -40 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -18 201 -21 -18 210 -21 minecraft:oak_log
execute if score #zs room matches 2 run fill -18 205 -21 -13 205 -21 minecraft:stone
execute if score #zs room matches 2 run fill -7 210 -21 -5 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:stone
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 2 positioned -10 201 -39 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -14 201 -39 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -6 203 -23 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -6 201 -25 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -10 201 -36 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -9 201 -26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -9 201 -39 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -4 201 -34 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -17 201 -37 run function rlk:room/prop/f_grass
return 3
