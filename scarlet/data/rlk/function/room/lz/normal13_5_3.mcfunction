# 구역 건설 (normal13_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -17 -6 200 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 200 -12 -9 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 201 -9 -20 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -6 -20 208 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 206 -11 -20 207 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -14 -20 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 204 -10 -20 204 -8 minecraft:granite
execute if score #zs room matches 2 run fill -20 210 -15 -20 210 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -20 -1 208 -19 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -5 -1 210 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 -6 -1 207 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -15 -1 206 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -7 208 -20 -5 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -4 210 -20 -2 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 203 -20 -11 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -13 210 -20 -10 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 208 -20 -4 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 203 -20 -5 204 -20 minecraft:granite
execute if score #zs room matches 2 run fill -15 201 -1 -15 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -18 202 -1 -18 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -18 202 -1 -13 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -18 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -9 -15 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -5 -13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -4 -19 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -4 -14 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -2 -16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -8 -18 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -8 -18 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -7 -19 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -7 -19 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -7 -16 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -5 -15 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -5 -15 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -2 -8 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -11 207 -2 -8 207 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -8 -16 207 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -17 208 -8 -16 208 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -9 -16 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 -9 -16 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 -14 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned -3 201 -2 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -13 201 -4 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -14 201 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -2 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -17 202 -3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -11 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -17 209 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -17 209 -8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -11 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -8 201 -5 run function rlk:room/prop/p_oak
execute if score #zs room matches 3 positioned -17 201 -17 run function rlk:room/prop/p_oak
return 3
