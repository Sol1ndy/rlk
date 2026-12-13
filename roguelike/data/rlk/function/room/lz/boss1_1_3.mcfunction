# 구역 건설 (boss1_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 7 -6 200 8 minecraft:gravel
execute if score #zs room matches 2 run fill -10 200 12 -9 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 208 12 -20 210 13 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 5 -20 202 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 0 -20 204 2 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 8 -20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 205 2 -20 205 5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 203 9 -1 204 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 9 -1 210 12 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 15 -1 204 18 minecraft:andesite
execute if score #zs room matches 2 run fill -9 206 0 -8 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -12 204 0 -10 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill -10 204 0 -7 206 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 203 19 -16 206 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -4 209 19 -2 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -18 207 19 -15 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 207 19 -15 209 19 minecraft:granite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 7 -16 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 9 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 14 minecraft:andesite
execute if score #zs room matches 2 run fill -17 208 14 -16 208 14 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 13 -16 207 13 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 13 -16 208 13 minecraft:podzol
execute if score #zs room matches 2 positioned -19 202 7 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -5 201 8 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -16 201 2 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 15 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -15 201 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -8 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -13 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -17 209 13 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -17 209 14 minecraft:short_grass keep
return 3
