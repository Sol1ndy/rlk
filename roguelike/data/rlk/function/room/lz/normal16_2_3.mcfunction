# 구역 건설 (normal16_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 33 8 200 36 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 201 33 0 203 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 34 0 210 38 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 203 34 0 206 35 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 20 19 204 24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 207 29 19 210 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 33 19 206 33 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 34 19 210 34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 207 34 19 208 34 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 27 19 202 30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 204 20 3 205 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 11 209 20 12 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 209 20 6 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 209 20 4 210 20 minecraft:granite
execute if score #zs room matches 2 run fill 0 209 39 1 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 39 4 203 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 39 3 207 39 minecraft:tuff
execute if score #zs room matches 2 run fill 3 208 39 4 210 39 minecraft:granite
execute if score #zs room matches 2 run fill 8 207 39 9 210 39 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 24 2 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 25 1 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 36 9 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 36 17 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 37 10 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 2 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 21 2 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 36 13 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 36 13 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 37 15 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 11 202 37 15 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 30 4 199 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 31 3 186 38 minecraft:dirt
execute if score #zs room matches 3 run fill 1 187 31 3 188 38 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 31 3 201 38 minecraft:air
execute if score #zs room matches 3 positioned 1 201 27 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 3 positioned 10 202 35 run function rlk:room/prop/p_crates
execute if score #zs room matches 3 positioned 12 203 38 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 3 positioned 6 201 37 run function rlk:room/prop/p_boulder
execute if score #zs room matches 3 positioned 17 201 23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 5 201 31 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 4 201 27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 5 201 36 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 17 201 26 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 12 203 38 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 9 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 14 201 27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned 5 201 29 run function rlk:room/prop/p_oak
return 4
