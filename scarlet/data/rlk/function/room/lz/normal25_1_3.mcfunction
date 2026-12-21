# 구역 건설 (normal25_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 1 -5 200 2 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 16 -20 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 9 -20 210 14 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 4 -20 205 7 minecraft:andesite
execute if score #zs room matches 2 run fill -20 205 1 -20 206 2 minecraft:andesite
execute if score #zs room matches 2 run fill -20 203 15 -20 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 2 -20 205 3 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 16 -1 201 17 minecraft:granite
execute if score #zs room matches 2 run fill -1 208 14 -1 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 11 -1 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 9 -1 206 11 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 9 -1 204 11 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 6 -1 204 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 210 0 -11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 206 0 -8 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 0 -19 201 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -11 210 0 -11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 209 0 -11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 19 -15 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 210 19 -4 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 210 19 -15 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 202 19 -5 204 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 1 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -4 201 5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 203 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -5 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -18 201 6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -9 209 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 3 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -4 201 12 run function rlk:room/prop/p_birch
return 3
