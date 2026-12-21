# 구역 건설 (normal29_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 204 -5 -20 205 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 208 -4 -20 208 -2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 209 -10 -20 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -16 -20 202 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -13 -20 210 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -14 -1 208 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -5 -1 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -20 -1 204 -15 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -17 -1 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 207 -20 -9 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -9 206 -20 -5 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -15 205 -20 -10 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 209 -20 -4 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 210 -20 -13 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 206 -1 -13 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 204 -1 -17 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -1 -3 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 209 -1 -4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 207 -1 -13 208 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -5 -9 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -4 -15 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -4 -9 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -3 -19 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -3 -8 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -4 -10 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -4 -10 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -3 -15 202 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -10 202 -3 -10 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -2 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -2 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -2 -9 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -3 -11 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -14 203 -3 -11 203 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -2 -15 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -17 203 -2 -15 203 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -4 -2 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -3 207 -4 -2 207 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -14 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -5 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -15 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -18 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 204 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -3 208 -4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -3 208 -3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -2 208 -4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -2 208 -2 minecraft:azalea_leaves[persistent=true] keep
return 3
