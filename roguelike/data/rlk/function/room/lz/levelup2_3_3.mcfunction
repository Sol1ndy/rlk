# 구역 건설 (levelup2_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -36 -12 200 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 206 -25 -20 207 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 208 -30 -20 209 -27 minecraft:granite
execute if score #zs room matches 2 run fill -20 208 -36 -20 210 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -30 -20 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 -29 -1 203 -24 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 -40 -1 208 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 -40 -1 208 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 -32 -1 207 -32 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -37 -1 209 -33 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -30 -1 202 -25 minecraft:andesite
execute if score #zs room matches 2 run fill -18 204 -40 -15 204 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 202 -40 -15 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -7 209 -40 -5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 210 -40 -2 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 202 -40 -2 203 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 207 -40 -3 207 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -13 208 -21 -9 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -8 208 -21 -4 208 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -13 209 -21 -10 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -11 201 -25 -7 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -24 -10 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -24 -2 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -22 -9 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -24 -7 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -9 202 -24 -7 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -2 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -2 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 -22 -7 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -8 202 -22 -7 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -39 -2 205 -39 minecraft:stone
execute if score #zs room matches 2 run fill -4 206 -39 -2 206 -39 minecraft:podzol
execute if score #zs room matches 2 positioned -8 202 -25 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -5 202 -24 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -8 201 -39 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -14 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -19 201 -22 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -7 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -13 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 -34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -10 201 -39 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -6 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -8 203 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -4 207 -39 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -3 207 -39 minecraft:azalea_leaves[persistent=true] keep
return 3
