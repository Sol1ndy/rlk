# 구역 건설 (normal12_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 2 -14 200 4 minecraft:gravel
execute if score #zs room matches 2 run fill -13 200 14 -9 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 203 14 -20 206 16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 204 11 -20 206 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 3 -20 204 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 10 -1 204 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 9 -1 208 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 10 -1 206 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 205 0 -3 207 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 204 0 -2 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 206 0 -7 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill -11 201 0 -8 203 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 210 19 -14 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 202 19 -9 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill -12 210 19 -12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 203 19 -3 203 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -5 210 19 -5 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 204 19 -12 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 7 -2 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 8 -5 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 9 -18 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 10 -19 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 10 -15 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 11 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 12 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 16 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 17 -16 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 18 -17 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 8 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 8 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 11 -17 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 11 -17 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 12 -16 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 12 -16 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 2 positioned -2 203 13 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -11 201 15 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -17 203 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 202 7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -6 201 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -14 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -9 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -16 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -10 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 3 run function rlk:room/prop/p_wildflower
return 3
