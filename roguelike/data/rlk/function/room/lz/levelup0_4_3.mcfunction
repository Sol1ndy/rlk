# 구역 건설 (levelup0_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 25 200 6 27 200 7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 28 200 8 30 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 20 204 9 20 207 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 15 20 201 16 minecraft:granite
execute if score #zs room matches 2 run fill 20 209 11 20 210 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 14 20 203 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 4 20 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 11 20 204 15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 208 7 39 210 10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 202 10 39 203 15 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 1 39 210 6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 201 10 39 203 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 8 39 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 26 209 0 31 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 25 206 0 30 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill 30 209 0 35 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 27 203 0 30 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill 21 206 0 26 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill 31 208 0 32 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill 26 209 19 26 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 35 210 19 39 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 31 209 19 36 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 21 201 5 22 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 6 22 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 7 24 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 8 25 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 8 38 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 14 24 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 15 23 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 31 201 15 34 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 16 34 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 17 34 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 18 34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 6 21 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 21 202 6 21 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 7 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 7 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 8 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 8 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 9 24 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 9 24 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 13 23 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 13 23 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 8 22 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 21 203 8 22 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 23 202 12 minecraft:dirt
execute if score #zs room matches 2 run fill 23 203 9 23 203 12 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 13 22 207 16 minecraft:stone
execute if score #zs room matches 2 run fill 21 208 13 22 208 16 minecraft:podzol
execute if score #zs room matches 2 positioned 21 202 5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 37 201 7 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 25 201 16 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 28 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 21 204 10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 32 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 31 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 31 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 36 202 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 29 201 5 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock 21 209 13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 21 209 14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 21 209 15 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 21 209 16 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 22 209 13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 22 209 14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 22 209 16 minecraft:azalea_leaves[persistent=true] keep
return 3
