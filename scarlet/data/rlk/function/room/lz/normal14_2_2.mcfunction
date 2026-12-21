# 구역 건설 (normal14_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -15 200 -19 -14 200 -17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -18 200 -17 -15 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 210 -6 -20 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 -4 -20 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -5 -20 201 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 201 -18 -20 210 -18 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 -14 -20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -7 -20 210 -5 minecraft:stone
execute if score #zs room matches 2 run fill -1 205 -6 -1 206 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -4 -1 203 -3 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 -12 -1 210 -10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -15 -1 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -12 -1 210 -9 minecraft:stone
execute if score #zs room matches 2 run fill -13 210 -20 -12 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 210 -20 -7 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 208 -20 -11 209 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -19 207 -20 -17 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 208 -1 -4 210 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -7 201 -1 -5 203 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -15 209 -1 -13 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -4 209 -1 -2 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 204 -1 -13 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 208 -1 -9 209 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -5 -7 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -4 -9 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -4 -2 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -3 -2 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -4 -7 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -4 -7 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -3 -9 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -3 -9 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -3 -3 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -3 -3 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -2 -4 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -2 -4 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -3 -14 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -17 207 -3 -14 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -20 186 -20 -16 199 -8 minecraft:stone
execute if score #zs room matches 3 run fill -19 186 -19 -17 186 -9 minecraft:moss_block
execute if score #zs room matches 3 run fill -19 187 -19 -17 188 -9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -19 189 -19 -17 201 -9 minecraft:air
execute if score #zs room matches 3 positioned -9 201 -17 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -10 201 -19 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -6 201 -11 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -8 201 -10 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -4 201 -13 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -8 201 -11 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -16 201 -7 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -10 201 -11 run function rlk:room/prop/f_flower
return 4
