# 구역 건설 (normal16_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 8 13 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 6 200 6 8 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 13 0 202 16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 209 8 0 210 8 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 208 15 0 208 16 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 205 16 19 207 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 4 19 210 5 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 2 19 210 2 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 6 19 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 1 19 210 6 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 16 19 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill 8 209 0 10 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 0 19 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 4 201 0 9 202 0 minecraft:andesite
execute if score #zs room matches 2 run fill 13 209 0 14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 204 19 2 206 19 minecraft:granite
execute if score #zs room matches 2 run fill 9 202 19 11 202 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 201 19 5 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 13 201 1 14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 7 16 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 1 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 1 18 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:andesite
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 10 18 207 10 minecraft:andesite
execute if score #zs room matches 2 run fill 18 208 10 18 208 10 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 7 18 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 7 18 208 9 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 10 17 207 10 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 10 17 208 10 minecraft:podzol
execute if score #zs room matches 2 positioned 6 201 3 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 4 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 202 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 3 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 4 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 1 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 2 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 11 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 17 209 8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 17 209 9 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 17 209 10 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 18 209 7 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 18 209 10 minecraft:azalea_leaves[persistent=true] keep
return 3
