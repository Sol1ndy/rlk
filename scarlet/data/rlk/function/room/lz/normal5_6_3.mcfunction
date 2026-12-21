# 구역 건설 (normal5_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:podzol
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 3 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -11 200 18 -10 200 19 minecraft:moss_block
execute if score #zs room matches 3 run fill -6 200 8 -2 200 11 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 206 12 -20 206 14 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 8 -20 204 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 5 -20 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 2 -1 210 3 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 2 -1 210 7 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 210 16 -1 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 209 9 -1 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -16 208 0 -14 208 0 minecraft:tuff
execute if score #zs room matches 4 run fill -9 209 0 -9 210 0 minecraft:moss_block
execute if score #zs room matches 4 run fill -8 202 0 -8 203 0 minecraft:tuff
execute if score #zs room matches 4 run fill -12 208 0 -10 208 0 minecraft:granite
execute if score #zs room matches 4 run fill -20 203 23 -20 206 27 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -20 203 36 -20 204 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 22 -20 210 26 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 31 -20 210 36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 210 26 -20 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -20 209 22 -20 210 25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 31 -1 203 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 205 30 -1 208 32 minecraft:moss_block
execute if score #zs room matches 4 run fill -1 209 23 -1 210 27 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 202 33 -1 203 33 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 29 -1 210 29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -1 203 35 -1 205 37 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -11 207 39 -6 210 39 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -3 205 39 -1 206 39 minecraft:andesite
execute if score #zs room matches 4 run fill -7 202 39 -4 203 39 minecraft:granite
execute if score #zs room matches 4 run fill -10 210 39 -7 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -7 201 39 -7 202 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -5 201 13 -2 201 23 minecraft:podzol
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 15 -13 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 16 -15 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 24 -16 201 25 minecraft:podzol
execute if score #zs room matches 4 run fill -18 201 26 -18 201 26 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 28 -11 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -15 201 29 -14 201 29 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 29 -9 201 30 minecraft:podzol
execute if score #zs room matches 4 run fill -12 201 30 -12 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 30 -8 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 31 -9 201 31 minecraft:podzol
execute if score #zs room matches 4 run fill -7 201 32 -3 201 33 minecraft:podzol
execute if score #zs room matches 4 run fill -2 201 33 -2 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 34 -3 201 34 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 36 -10 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 37 -11 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -13 201 38 -13 201 38 minecraft:podzol
execute if score #zs room matches 4 run fill -19 201 16 -16 201 23 minecraft:dirt
execute if score #zs room matches 4 run fill -19 202 16 -16 202 23 minecraft:podzol
execute if score #zs room matches 4 run fill -11 201 30 -11 201 36 minecraft:dirt
execute if score #zs room matches 4 run fill -11 202 30 -11 202 36 minecraft:podzol
execute if score #zs room matches 4 run fill -10 201 31 -10 201 35 minecraft:dirt
execute if score #zs room matches 4 run fill -10 202 31 -10 202 35 minecraft:podzol
execute if score #zs room matches 4 run fill -9 201 32 -9 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -9 202 32 -9 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -8 201 34 -4 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -8 202 34 -4 202 38 minecraft:podzol
execute if score #zs room matches 4 run fill -3 201 35 -3 201 38 minecraft:dirt
execute if score #zs room matches 4 run fill -3 202 35 -3 202 38 minecraft:podzol
execute if score #zs room matches 4 positioned -17 202 15 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned -13 201 30 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 4 positioned -10 203 35 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned -19 201 33 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 4 positioned -11 201 8 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 4 positioned -2 201 29 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 4 positioned -19 203 21 run function rlk:room/prop/p_boulder
execute if score #zs room matches 4 positioned -4 203 38 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 4 positioned -14 201 35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -6 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -2 202 20 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -11 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -6 201 29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -10 201 26 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -17 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -7 201 14 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -10 201 9 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -19 203 20 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -16 201 38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -12 201 18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 4 positioned -7 202 32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -16 203 18 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -14 201 33 run function rlk:room/prop/p_dandelion
return 5
