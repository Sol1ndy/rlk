# 구역 건설 (first8_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -10 -9 200 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 200 -9 -5 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -7 200 -11 -6 200 -9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 204 -16 -20 207 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 -1 -20 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -5 -20 210 -3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -11 -1 210 -10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 208 -14 -1 210 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -3 -1 204 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 207 -20 -1 210 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -10 -1 210 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 208 -20 -7 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 202 -20 -1 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -20 -5 201 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -9 203 -1 -6 204 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -9 210 -1 -7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 -1 -10 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -13 -15 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -12 -15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -15 -18 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -15 -18 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -13 -17 202 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -12 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -12 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -11 -17 201 -10 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -11 -17 202 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -15 -19 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -15 -19 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -13 -18 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -13 -18 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -12 -17 202 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -17 203 -12 -17 203 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -7 -16 206 -6 minecraft:andesite
execute if score #zs room matches 2 run fill -17 207 -7 -16 207 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -3 -5 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -8 207 -3 -5 207 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -19 204 -12 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -7 201 -4 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -17 201 -19 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -8 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -15 202 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -17 208 -7 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -17 208 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -8 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 208 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -5 208 -3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -5 201 -7 run function rlk:room/prop/p_oak
execute if score #zs room matches 3 positioned -5 201 -9 run function rlk:room/prop/p_grass
return 3
