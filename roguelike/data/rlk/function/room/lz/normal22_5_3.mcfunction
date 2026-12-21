# 구역 건설 (normal22_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 3 -7 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 202 1 -20 204 1 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 209 16 -20 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 207 11 -20 209 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 208 5 -20 210 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 11 -20 210 11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 10 -20 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 7 -1 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 6 -1 204 6 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 11 -1 203 13 minecraft:andesite
execute if score #zs room matches 2 run fill -1 210 9 -1 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 208 4 -1 210 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 210 0 -14 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -15 206 0 -11 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill -11 203 0 -8 205 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 206 19 -16 208 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 203 19 -14 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -16 209 19 -14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 5 -2 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 6 -5 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 14 -2 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 15 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 7 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 7 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -4 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 14 -4 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 15 -5 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 15 -5 202 15 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 15 -3 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 15 -3 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -6 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -6 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 16 -2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 16 -2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 17 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 16 -5 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -5 203 16 -5 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 17 -6 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -10 203 17 -6 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 17 -4 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill -4 203 17 -4 203 18 minecraft:podzol
execute if score #zs room matches 2 positioned -16 201 11 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 2 positioned -12 203 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -5 202 8 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -17 201 7 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -9 204 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 202 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -6 201 6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -4 203 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -9 201 12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -14 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -5 201 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned -15 201 6 run function rlk:room/prop/p_oak_big
return 3
