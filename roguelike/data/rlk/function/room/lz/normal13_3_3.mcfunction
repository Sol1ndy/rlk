# 구역 건설 (normal13_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -31 9 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 208 -27 0 210 -26 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -33 0 202 -29 minecraft:granite
execute if score #zs room matches 2 run fill 0 207 -34 0 208 -29 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 -37 0 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 206 -39 0 207 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 0 202 -27 0 202 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 201 -32 19 204 -31 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 205 -23 19 205 -22 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 -25 19 206 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 206 -32 19 208 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 -25 19 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 5 210 -40 8 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 208 -40 12 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 3 210 -40 3 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 210 -21 7 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 208 -21 3 208 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 9 210 -21 9 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 206 -21 17 209 -21 minecraft:granite
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -33 18 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -31 17 201 -31 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -30 16 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -29 15 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -26 16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -22 18 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -30 17 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 -30 17 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -29 16 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -29 16 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -25 18 201 -23 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -25 18 202 -23 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -28 18 207 -27 minecraft:andesite
execute if score #zs room matches 2 run fill 18 208 -28 18 208 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -31 18 207 -29 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -31 18 208 -29 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -26 18 207 -26 minecraft:stone
execute if score #zs room matches 2 run fill 18 208 -26 18 208 -26 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 -35 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 4 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 16 202 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 4 201 -27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 3 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 18 209 -31 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 -30 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -29 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 -26 minecraft:short_grass keep
return 3
