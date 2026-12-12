# 구역 건설 (normal2_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 8 30 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 33 200 7 37 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 20 210 7 20 210 9 minecraft:granite
execute if score #zs room matches 2 run fill 20 208 3 20 210 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 203 13 20 204 14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 210 13 20 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 209 11 20 209 16 minecraft:andesite
execute if score #zs room matches 2 run fill 20 209 2 20 210 4 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 207 15 39 210 16 minecraft:tuff
execute if score #zs room matches 2 run fill 39 209 6 39 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 208 2 39 209 3 minecraft:granite
execute if score #zs room matches 2 run fill 39 210 8 39 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 207 0 23 208 0 minecraft:granite
execute if score #zs room matches 2 run fill 23 203 0 23 204 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 29 209 0 33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 22 202 0 23 202 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 210 0 24 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 24 207 19 28 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 207 19 35 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 34 206 19 38 207 19 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 3 23 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 21 201 4 21 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 5 23 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 6 25 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 25 201 7 25 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 8 22 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 9 24 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 22 201 5 22 201 7 minecraft:dirt
execute if score #zs room matches 2 run fill 22 202 5 22 202 7 minecraft:podzol
execute if score #zs room matches 2 run fill 23 201 6 23 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 23 202 6 23 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 24 201 7 24 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 24 202 7 24 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 30 186 15 39 199 19 minecraft:stone
execute if score #zs room matches 3 run fill 31 186 16 38 186 18 minecraft:dirt
execute if score #zs room matches 3 run fill 31 187 16 38 188 18 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 31 189 16 38 201 18 minecraft:air
execute if score #zs room matches 3 positioned 36 201 13 run function rlk:room/prop/p_lantern
execute if score #zs room matches 3 positioned 38 201 5 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned 23 201 15 run function rlk:room/prop/p_lantern
execute if score #zs room matches 3 positioned 35 201 9 run function rlk:room/prop/p_crates
execute if score #zs room matches 3 positioned 23 202 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 24 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 34 201 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 35 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 36 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 35 201 17 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 36 201 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 34 201 11 run function rlk:room/prop/p_dandelion
return 4
