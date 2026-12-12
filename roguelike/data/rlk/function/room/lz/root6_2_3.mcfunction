# 구역 건설 (root6_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -31 -3 200 -30 minecraft:gravel
execute if score #zs room matches 2 run fill -4 200 -29 -3 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -14 200 -23 -10 200 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -38 -20 201 -36 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -32 -20 210 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 -39 -20 204 -34 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -39 -20 210 -39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -35 -1 210 -34 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 210 -28 -1 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 -35 -1 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 -31 -1 202 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 206 -34 -1 208 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 207 -36 -1 207 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -40 -15 203 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 203 -40 -1 205 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -13 210 -40 -13 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 201 -40 -14 202 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -15 202 -40 -14 202 -40 minecraft:granite
execute if score #zs room matches 2 run fill -18 205 -40 -18 207 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -19 201 -21 -16 201 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -15 209 -21 -12 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 203 -21 -11 203 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -39 -9 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -39 -4 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -38 -10 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -38 -3 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -37 -11 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -37 -3 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -35 -19 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -35 -15 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -35 -6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -34 -4 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -33 -18 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -27 -19 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -39 -6 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -39 -6 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -38 -9 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -38 -9 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -38 -5 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -38 -5 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 -37 -10 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -10 202 -37 -10 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -37 -4 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -37 -4 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -34 -18 201 -34 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -34 -18 202 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -33 -19 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -33 -19 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -38 -11 206 -38 minecraft:andesite
execute if score #zs room matches 2 run fill -12 207 -38 -11 207 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -39 -11 206 -39 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -39 -11 207 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -38 -13 206 -38 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -38 -13 207 -38 minecraft:podzol
execute if score #zs room matches 2 positioned -19 203 -34 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -4 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -6 201 -28 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 -25 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -16 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -5 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -12 208 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 208 -38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -11 208 -39 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -11 208 -38 minecraft:short_grass keep
return 3
