# 구역 건설 (levelup3_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 7 200 16 8 200 18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 200 7 4 200 8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -19 200 16 -15 200 17 minecraft:gravel
execute if score #zs room matches 3 run fill -20 201 8 -20 204 9 minecraft:andesite
execute if score #zs room matches 3 run fill -20 204 8 -20 206 9 minecraft:granite
execute if score #zs room matches 3 run fill -20 205 14 -20 205 19 minecraft:andesite
execute if score #zs room matches 3 run fill -20 207 5 -20 210 6 minecraft:granite
execute if score #zs room matches 3 run fill -20 204 7 -20 207 7 minecraft:andesite
execute if score #zs room matches 3 run fill -20 207 0 -20 209 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -5 203 0 -1 204 0 minecraft:andesite
execute if score #zs room matches 3 run fill -17 201 0 -17 204 0 minecraft:tuff
execute if score #zs room matches 3 run fill -3 210 0 -1 210 0 minecraft:moss_block
execute if score #zs room matches 3 run fill -17 205 0 -17 205 0 minecraft:tuff
execute if score #zs room matches 3 run fill -13 208 19 -9 209 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -8 210 19 -5 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -15 208 19 -11 210 19 minecraft:tuff
execute if score #zs room matches 3 run fill 19 204 12 19 206 17 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 201 8 19 204 12 minecraft:mossy_cobblestone
execute if score #zs room matches 3 run fill 19 209 13 19 210 18 minecraft:tuff
execute if score #zs room matches 3 run fill 3 203 0 3 205 0 minecraft:tuff
execute if score #zs room matches 3 run fill 10 204 0 13 206 0 minecraft:andesite
execute if score #zs room matches 3 run fill 1 207 0 4 209 0 minecraft:andesite
execute if score #zs room matches 3 run fill 12 209 0 13 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 8 210 0 11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 5 205 0 5 205 0 minecraft:granite
execute if score #zs room matches 3 run fill 15 205 19 16 205 19 minecraft:tuff
execute if score #zs room matches 3 run fill 4 202 19 8 205 19 minecraft:andesite
execute if score #zs room matches 3 run fill 5 210 19 8 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 6 203 19 11 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 209 19 15 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill 7 203 19 8 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 1 -16 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 1 -9 201 2 minecraft:podzol
execute if score #zs room matches 4 run fill 0 201 1 1 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 1 12 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 3 2 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 3 10 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 4 1 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 4 3 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 9 201 4 9 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 4 11 201 4 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 5 -9 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 5 4 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 6 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 10 17 201 11 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 11 18 201 12 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 12 -6 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 14 -7 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 14 13 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 15 -13 201 16 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill 10 201 15 11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 17 -11 201 17 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 11 201 18 12 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 18 18 201 18 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 1 -11 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill -15 202 1 -11 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 1 10 201 2 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 1 10 202 2 minecraft:podzol
execute if score #zs room matches 4 run fill -14 201 3 -11 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill -14 202 3 -11 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 3 9 201 3 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 3 9 202 3 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 4 -11 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill -13 202 4 -11 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 4 8 201 4 minecraft:dirt
execute if score #zs room matches 4 run fill 4 202 4 8 202 4 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 4 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 12 17 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 12 17 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 13 18 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 18 202 13 18 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 15 -8 201 16 minecraft:dirt
execute if score #zs room matches 4 run fill -12 202 15 -8 202 16 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 15 13 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill 12 202 15 13 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 18 13 201 18 minecraft:dirt
execute if score #zs room matches 4 run fill 13 202 18 13 202 18 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 3 14 205 3 minecraft:andesite
execute if score #zs room matches 4 run fill 13 206 3 14 206 3 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 17 2 205 18 minecraft:andesite
execute if score #zs room matches 4 run fill 2 206 17 2 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 17 6 205 17 minecraft:andesite
execute if score #zs room matches 4 run fill 6 206 17 6 206 17 minecraft:podzol
execute if score #zs room matches 4 run fill 13 201 4 14 205 4 minecraft:stone
execute if score #zs room matches 4 run fill 13 206 4 14 206 4 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 17 5 205 18 minecraft:stone
execute if score #zs room matches 4 run fill 3 206 17 5 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill 6 201 18 6 205 18 minecraft:stone
execute if score #zs room matches 4 run fill 6 206 18 6 206 18 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 3 -10 207 3 minecraft:andesite
execute if score #zs room matches 4 run fill -10 208 3 -10 208 3 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 3 -9 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 3 -9 208 4 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 4 -10 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 4 -10 208 4 minecraft:podzol
execute if score #zs room matches 4 positioned 15 201 6 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned 7 203 1 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned -7 202 14 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned -5 201 8 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 4 positioned -1 201 10 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -17 202 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 5 202 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -3 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -12 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -1 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -18 201 3 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned 13 203 16 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -8 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 15 202 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 18 203 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 18 201 1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned 12 202 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 1 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 6 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned 5 203 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 run setblock -10 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 2 207 18 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 207 17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 207 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 207 17 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 207 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 5 207 17 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 6 207 18 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 13 207 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 13 207 4 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 14 207 3 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 14 207 4 minecraft:short_grass keep
return 5
