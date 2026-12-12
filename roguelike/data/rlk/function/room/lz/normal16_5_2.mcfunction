# 구역 건설 (normal16_5, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 7 -26 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 0 -40 210 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 6 -40 205 11 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 206 14 -40 209 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 9 -40 209 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 10 -40 210 10 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 210 14 -21 210 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 10 -21 210 11 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 206 8 -21 206 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -29 201 0 -29 203 0 minecraft:stone
execute if score #zs room matches 2 run fill -36 207 0 -32 207 0 minecraft:stone
execute if score #zs room matches 2 run fill -25 201 0 -23 203 0 minecraft:stone
execute if score #zs room matches 2 run fill -38 205 0 -37 206 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 201 19 -35 202 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -23 210 19 -23 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -33 208 19 -28 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -33 201 19 -33 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -33 201 1 -33 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 1 -26 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 2 -26 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 3 -27 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 5 -28 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 11 -35 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 12 -36 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 13 -37 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 14 -38 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -26 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 1 -28 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 1 -28 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 2 -27 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 2 -27 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 15 -35 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -35 202 15 -35 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 16 -36 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 16 -36 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 16 -28 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -34 202 16 -28 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 18 -28 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 18 -28 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 18 -30 207 18 minecraft:stone
execute if score #zs room matches 2 run fill -35 208 18 -30 208 18 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 0 -35 199 7 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 1 -36 186 6 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 187 1 -36 188 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 1 -36 201 6 minecraft:air
execute if score #zs room matches 3 positioned -25 201 3 run function rlk:room/prop/f_log_x
execute if score #zs room matches 3 positioned -29 202 5 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -37 201 1 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -25 201 16 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -28 203 2 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -29 203 17 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -26 201 11 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -35 201 9 run function rlk:room/prop/f_grass
return 4
