# 구역 건설 (normal11_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -11 -7 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 -12 -20 205 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -12 -20 210 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -6 -20 209 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 205 -10 -20 207 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 209 -6 -20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 -6 -20 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 206 -4 -1 207 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 -10 -1 207 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -7 -1 207 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -9 -1 203 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 -20 -18 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 210 -20 -15 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 203 -20 -14 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -8 207 -1 -5 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -7 210 -1 -3 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 209 -1 -15 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned -17 202 -13 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -7 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 202 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -5 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -15 201 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -6 201 -15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -4 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -11 201 -7 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -2 201 -18 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 run setblock -19 209 -9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -19 209 -8 minecraft:azalea_leaves[persistent=true] keep
return 3
