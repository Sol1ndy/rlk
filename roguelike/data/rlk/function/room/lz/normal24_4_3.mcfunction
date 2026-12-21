# 구역 건설 (normal24_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -38 -16 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -12 200 -31 -11 200 -30 minecraft:gravel
execute if score #zs room matches 2 run fill -20 207 -26 -20 210 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 208 -30 -20 210 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -23 -20 210 -21 minecraft:granite
execute if score #zs room matches 2 run fill -1 208 -35 -1 209 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 -27 -1 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 -29 -1 207 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -34 -1 207 -32 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 204 -36 -1 206 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 209 -40 -1 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 203 -40 -3 205 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 204 -40 -8 205 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -12 205 -40 -9 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 206 -21 -9 206 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 210 -21 -9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -10 209 -21 -6 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 203 -21 -8 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -7 201 -39 -7 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -35 -6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -34 -5 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -33 -2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -39 -5 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -39 -5 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -38 -6 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -38 -6 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -35 -5 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -35 -5 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -34 -2 201 -34 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -34 -2 202 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 202 -35 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 -39 -2 203 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -38 -5 202 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 -38 -5 203 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -37 -10 207 -37 minecraft:andesite
execute if score #zs room matches 2 run fill -11 208 -37 -10 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -22 -7 207 -22 minecraft:andesite
execute if score #zs room matches 2 run fill -7 208 -22 -7 208 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -36 -10 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -11 208 -36 -10 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -23 -2 207 -23 minecraft:stone
execute if score #zs room matches 2 run fill -7 208 -23 -2 208 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -22 -2 207 -22 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -22 -2 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -13 201 -25 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -16 201 -35 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned -3 201 -28 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -11 201 -24 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -5 202 -34 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -9 201 -38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -9 201 -39 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -18 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -19 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 201 -24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -2 201 -26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -10 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -7 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -6 209 -22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -5 209 -22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -4 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -4 209 -22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -3 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -3 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -23 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -2 209 -22 minecraft:azalea_leaves[persistent=true] keep
return 3
