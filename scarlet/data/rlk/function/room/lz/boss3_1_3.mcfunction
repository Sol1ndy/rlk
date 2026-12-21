# 구역 건설 (boss3_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -10 -12 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 203 -6 -20 206 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -11 -20 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -13 -1 206 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -7 -1 203 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -12 -1 207 -8 minecraft:granite
execute if score #zs room matches 2 run fill -1 206 -11 -1 208 -6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 -17 -1 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 205 -20 -11 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -7 208 -20 -5 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -15 202 -20 -11 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -3 204 -20 -3 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -6 201 -20 -1 202 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 204 -20 -3 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -6 209 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -4 209 -1 -4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 208 -1 -15 210 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 210 -1 -9 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 210 -1 -14 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 201 -1 -2 204 -1 minecraft:granite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -17 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -18 -15 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -16 -13 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -16 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -16 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -15 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -15 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -15 201 -5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -19 202 -9 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -19 202 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -19 202 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -14 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -12 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -14 201 -18 run function rlk:room/prop/p_wildflower
return 3
