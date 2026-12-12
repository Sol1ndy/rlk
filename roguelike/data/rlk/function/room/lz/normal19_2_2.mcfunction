# 구역 건설 (normal19_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -37 200 -6 -33 200 -5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -27 200 -11 -23 200 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -29 200 -19 -28 200 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 -14 -40 204 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 202 -11 -40 203 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 207 -6 -40 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 -8 -40 202 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -19 -21 210 -19 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 210 -8 -21 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 -8 -21 207 -5 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -21 210 -14 -21 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 -4 -21 204 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 208 -18 -21 209 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -23 201 -20 -23 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -39 210 -20 -36 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -34 205 -20 -29 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -28 206 -1 -23 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -25 202 -1 -24 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -39 207 -1 -35 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -36 206 -1 -33 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -35 209 -1 -33 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -32 201 -5 -27 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 -4 -31 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -4 -22 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -3 -31 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -3 -22 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -2 -26 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -4 -27 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -4 -27 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -3 -26 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -3 -26 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -2 -29 207 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -30 208 -2 -29 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 -2 -31 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -31 208 -2 -31 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -11 -35 199 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -10 -36 186 -2 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 187 -10 -36 188 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -10 -36 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -31 202 -5 run function rlk:room/prop/f_log_x
execute if score #zs room matches 3 positioned -22 201 -17 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -36 201 -4 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -35 201 -12 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -24 201 -14 run function rlk:room/prop/f_moss
return 4
