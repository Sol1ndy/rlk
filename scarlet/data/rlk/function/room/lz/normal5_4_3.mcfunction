# 구역 건설 (normal5_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -29 -10 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -9 200 -34 -8 200 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 200 -39 -2 200 -36 minecraft:gravel
execute if score #zs room matches 2 run fill -20 204 -23 -20 204 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 -26 -20 203 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -20 205 -38 -20 208 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -37 -20 202 -32 minecraft:andesite
execute if score #zs room matches 2 run fill -20 203 -31 -20 205 -29 minecraft:granite
execute if score #zs room matches 2 run fill -1 205 -25 -1 205 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -36 -1 204 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 208 -25 -1 208 -25 minecraft:granite
execute if score #zs room matches 2 run fill -19 209 -40 -14 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -3 206 -40 -2 207 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 210 -40 -5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -40 -1 206 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -10 210 -21 -10 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 202 -21 -11 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 206 -21 -2 206 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -39 -19 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -39 -8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -35 -10 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -34 -15 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -31 -19 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -30 -16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -39 -10 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -39 -10 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -36 -18 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -36 -10 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -36 -10 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -35 -15 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -35 -15 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -34 -19 201 -32 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -34 -19 202 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -34 -16 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 -34 -16 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -24 -19 207 -22 minecraft:andesite
execute if score #zs room matches 2 run fill -19 208 -24 -19 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -36 -16 207 -35 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 -36 -16 208 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -25 -19 207 -25 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -25 -19 208 -25 minecraft:podzol
execute if score #zs room matches 2 positioned -19 202 -30 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -3 201 -39 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -19 201 -26 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -9 201 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -19 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -19 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -15 201 -27 run function rlk:room/prop/p_birch
return 3
