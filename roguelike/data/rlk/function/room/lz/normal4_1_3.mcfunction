# 구역 건설 (normal4_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 8 -13 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill -20 207 5 -20 210 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 10 -20 204 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 8 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 0 -20 206 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 6 -1 205 6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 207 18 -1 208 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 2 -1 206 3 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 5 -1 210 5 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 2 -1 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 12 -1 209 13 minecraft:andesite
execute if score #zs room matches 2 run fill -14 208 0 -13 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 207 0 -12 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill -8 204 0 -5 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -7 202 0 -3 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 206 19 -11 206 19 minecraft:granite
execute if score #zs room matches 2 run fill -19 201 19 -19 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 206 19 -9 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -2 203 19 -1 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill -7 201 19 -4 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 209 19 -13 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -8 201 1 -7 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 2 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 3 -6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 3 -2 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 4 -8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 4 -3 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 12 -3 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 1 -2 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 1 -2 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 3 -3 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 3 -3 202 3 minecraft:podzol
execute if score #zs room matches 2 positioned -13 201 1 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -18 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -10 201 13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -10 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 202 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -19 201 2 run function rlk:room/prop/p_grass
return 3
