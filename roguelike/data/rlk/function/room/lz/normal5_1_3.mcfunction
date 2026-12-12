# 구역 건설 (normal5_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -17 -10 200 -16 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 204 -13 -20 206 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -13 -20 202 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 -8 -20 205 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -11 -20 205 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 -13 -20 204 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -16 -1 210 -13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -14 -1 203 -9 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 -9 -1 205 -7 minecraft:granite
execute if score #zs room matches 2 run fill -1 206 -3 -1 209 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 208 -13 -1 210 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 -9 -1 205 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -11 201 -20 -6 202 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -7 209 -20 -3 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 -20 -15 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 202 -1 -9 202 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -3 202 -1 -3 202 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -5 209 -1 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 208 -1 -9 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -3 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 -9 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -5 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -19 209 -6 minecraft:azalea_leaves[persistent=true] keep
return 3
