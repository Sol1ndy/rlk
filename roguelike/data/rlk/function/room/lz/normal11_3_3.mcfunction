# 구역 건설 (normal11_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -38 200 -30 -35 200 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -40 -40 204 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -40 208 -37 -40 210 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 -28 -40 210 -23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -35 -40 210 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 201 -27 -40 202 -26 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -26 -21 202 -22 minecraft:andesite
execute if score #zs room matches 2 run fill -21 210 -33 -21 210 -30 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 206 -35 -21 207 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 205 -40 -29 205 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 205 -40 -27 205 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -25 201 -40 -25 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -30 207 -40 -29 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 201 -40 -26 202 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -36 208 -21 -32 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -23 210 -21 -23 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 209 -21 -31 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 205 -21 -32 207 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 206 -21 -34 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -28 201 -39 -27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -39 -22 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -37 -29 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -37 -23 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -36 -27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -28 -37 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -24 -39 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -39 -24 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -39 -24 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -38 -27 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 -38 -27 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -38 -23 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -38 -23 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -36 -37 207 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -37 208 -36 -37 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 207 -27 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 -29 -39 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -37 -36 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill -37 208 -37 -36 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -36 -36 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -36 208 -36 -36 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 207 -25 minecraft:stone
execute if score #zs room matches 2 run fill -39 208 -26 -39 208 -25 minecraft:podzol
execute if score #zs room matches 2 positioned -31 201 -37 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -33 201 -35 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned -27 203 -37 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -39 201 -39 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -37 201 -35 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 202 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -32 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -33 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -38 202 -24 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -26 203 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -39 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 209 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 209 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 209 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -37 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -37 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -36 209 -37 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -37 201 -33 run function rlk:room/prop/p_oak
return 3
