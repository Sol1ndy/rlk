# 구역 건설 (normal26_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -23 200 -30 -22 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -26 200 -24 -24 200 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 203 -35 -40 204 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 206 -33 -40 208 -33 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -40 210 -39 -40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 204 -26 -21 207 -25 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -35 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -29 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 -36 -21 205 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 204 -40 -32 207 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -40 -37 206 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 206 -40 -30 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -35 206 -40 -33 208 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 206 -40 -31 208 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -30 210 -40 -25 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -32 210 -21 -32 210 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -24 206 -21 -21 206 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -29 210 -21 -29 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -34 201 -39 -34 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -39 -29 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -39 -25 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -38 -28 201 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -37 -22 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -36 -30 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -35 -31 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -39 -30 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -39 -30 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -39 -23 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -39 -23 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -38 -22 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -38 -22 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -37 -33 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -37 -33 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -37 -30 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -37 -30 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -39 -22 202 -39 minecraft:dirt
execute if score #zs room matches 2 run fill -22 203 -39 -22 203 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 206 -27 minecraft:andesite
execute if score #zs room matches 2 run fill -39 207 -29 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -26 minecraft:stone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 -37 -31 207 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -32 208 -37 -31 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 -40 -36 199 -33 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 -39 -37 186 -34 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 -39 -37 188 -34 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 -39 -37 201 -34 minecraft:air
execute if score #zs room matches 3 positioned -36 201 -35 run function rlk:room/prop/p_crates
execute if score #zs room matches 3 positioned -36 201 -27 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 3 positioned -27 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -25 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -29 201 -34 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned -24 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -24 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -38 201 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -32 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned -30 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -25 201 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 run setblock -39 208 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -39 208 -28 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -39 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -39 208 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -32 209 -37 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -32 209 -36 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -31 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 positioned -37 201 -31 run function rlk:room/prop/p_birch
return 4
