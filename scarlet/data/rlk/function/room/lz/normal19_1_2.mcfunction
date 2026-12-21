# 구역 건설 (normal19_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -7 -12 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -17 200 -14 -16 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -14 200 -12 -11 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 -16 -20 204 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 -8 -20 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -13 -20 207 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -20 -20 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 202 -19 -20 203 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -11 -20 201 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 -17 -1 206 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 204 -6 -1 207 -3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 203 -1 -1 204 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 209 -11 -1 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 204 -20 -11 205 -20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -15 208 -20 -12 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 204 -20 -14 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 207 -1 -3 208 -1 minecraft:stone
execute if score #zs room matches 2 run fill -9 209 -1 -5 209 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -8 204 -1 -8 205 -1 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -11 209 -1 -11 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 201 -1 -9 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -5 201 -1 -3 202 -1 minecraft:cobblestone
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
execute if score #zs room matches 2 positioned -6 202 -16 run function rlk:room/prop/f_bush_a
execute if score #zs room matches 2 positioned -19 201 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 201 -14 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -18 201 -12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -4 202 -5 run function rlk:room/prop/f_petal
return 3
