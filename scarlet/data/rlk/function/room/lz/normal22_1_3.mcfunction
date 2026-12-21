# 구역 건설 (normal22_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -9 -11 200 -8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -7 200 -17 -4 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -20 207 -9 -20 207 -9 minecraft:granite
execute if score #zs room matches 2 run fill -20 209 -7 -20 209 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -9 -20 209 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 -4 -20 204 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 204 -17 -20 207 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 204 -9 -20 204 -9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -12 -1 205 -12 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -15 -1 210 -13 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 -17 -1 202 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -12 208 -20 -10 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -13 202 -20 -10 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -11 209 -20 -8 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 202 -20 -14 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -10 209 -20 -10 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -14 204 -1 -11 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -11 210 -1 -6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 -1 -11 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 201 -1 -15 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -12 -3 201 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -11 -2 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -10 -5 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -3 -2 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -2 -3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -10 -3 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 -10 -3 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -9 -2 201 -7 minecraft:dirt
execute if score #zs room matches 2 run fill -2 202 -9 -2 202 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -3 201 -6 -3 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill -3 202 -6 -3 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -6 -2 207 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -2 208 -6 -2 208 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -2 201 -4 -2 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill -2 208 -4 -2 208 -4 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 -2 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -2 201 -19 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -3 202 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 202 -6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -12 201 -10 run function rlk:room/prop/p_dandelion
return 3
