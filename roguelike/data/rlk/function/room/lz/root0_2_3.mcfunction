# 구역 건설 (root0_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -29 200 -14 -25 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 200 -14 -26 200 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 -7 -40 206 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -40 202 -19 -40 204 -16 minecraft:granite
execute if score #zs room matches 2 run fill -40 205 -10 -40 207 -8 minecraft:granite
execute if score #zs room matches 2 run fill -40 204 -3 -40 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 -9 -40 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -13 -21 201 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 203 -20 -21 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -21 210 -7 -21 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -14 -21 210 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 -3 -21 208 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 -19 -21 203 -15 minecraft:andesite
execute if score #zs room matches 2 run fill -37 206 -20 -34 208 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -30 210 -20 -28 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -22 203 -20 -22 204 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 203 -20 -37 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -38 204 -1 -37 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -29 201 -1 -26 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -35 204 -1 -33 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -32 205 -1 -32 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -19 -34 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -18 -34 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -17 -33 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -35 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -13 -38 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -6 -35 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -5 -33 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -4 -35 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -3 -37 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -19 -37 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -19 -37 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -18 -36 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -18 -36 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -14 -38 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -14 -38 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -13 -39 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -13 -39 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -6 -38 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -6 -38 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -5 -36 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -5 -36 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -19 -25 206 -19 minecraft:andesite
execute if score #zs room matches 2 run fill -27 207 -19 -25 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -28 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -28 207 -19 -28 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -39 203 -5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -34 202 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -38 202 -13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -36 203 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -34 201 -9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -30 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -23 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -36 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -22 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -26 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -26 208 -19 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -25 208 -19 minecraft:short_grass keep
return 3
