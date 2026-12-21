# 구역 건설 (root1_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -34 200 8 -32 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill -30 200 14 -28 200 15 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 209 4 -40 210 7 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 1 -40 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 8 -40 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 1 -40 205 5 minecraft:tuff
execute if score #zs room matches 2 run fill -40 202 12 -40 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 17 -21 209 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 210 3 -21 210 4 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 4 -21 207 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 1 -21 210 4 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 207 11 -21 208 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -32 208 0 -32 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -39 205 0 -38 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 204 0 -33 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill -28 209 0 -28 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -24 209 0 -23 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 210 0 -28 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 201 19 -37 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill -39 208 19 -36 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill -37 210 19 -34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 206 19 -33 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -29 201 2 -29 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 5 -30 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 6 -39 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 6 -35 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 7 -38 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 1 -39 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 1 -39 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 1 -30 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -31 202 1 -30 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 4 -38 201 6 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 4 -38 202 6 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 4 -32 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 4 -32 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 5 -35 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 5 -35 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 1 -32 202 2 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 1 -32 203 2 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 3 -35 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 3 -35 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 3 -32 202 3 minecraft:dirt
execute if score #zs room matches 2 run fill -32 203 3 -32 203 3 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 4 -35 202 4 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 4 -35 203 4 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -27 207 1 minecraft:stone
execute if score #zs room matches 2 run fill -29 208 1 -27 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 3 -33 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -34 208 3 -33 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -37 201 15 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -27 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -38 203 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -28 201 11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -35 204 4 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 202 5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -38 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -23 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -27 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -26 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -34 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -34 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -33 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -33 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -29 209 1 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -28 209 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -27 209 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -29 201 16 run function rlk:room/prop/p_oak
return 3
