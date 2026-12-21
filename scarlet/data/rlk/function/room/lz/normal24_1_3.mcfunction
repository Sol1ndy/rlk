# 구역 건설 (normal24_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 -13 -16 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 -13 -20 201 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 -13 -20 208 -11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 209 -8 -20 210 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 -12 -20 207 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -6 -1 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -11 -1 202 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -10 -1 209 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -8 -1 208 -3 minecraft:granite
execute if score #zs room matches 2 run fill -1 201 -15 -1 201 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 205 -20 -14 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 207 -20 -13 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 210 -20 -6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 207 -20 -3 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 204 -20 -11 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 207 -1 -10 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 -1 -17 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -16 210 -1 -12 210 -1 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 2 run fill -15 201 -19 -15 206 -19 minecraft:andesite
execute if score #zs room matches 2 run fill -15 207 -19 -15 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -19 -16 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -17 207 -19 -16 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -17 -5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -17 -5 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -4 202 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -9 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 202 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -8 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -5 202 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -18 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -7 201 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -16 208 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -15 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -6 209 -17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 209 -16 minecraft:azalea_leaves[persistent=true] keep
return 3
