# 구역 건설 (normal16_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 9 -8 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 2 -20 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 5 -20 210 10 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 15 -1 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 4 -1 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 10 -1 210 12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 7 -1 204 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 201 0 -10 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -19 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 201 0 -11 202 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 206 0 -8 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 209 0 -2 210 0 minecraft:granite
execute if score #zs room matches 2 run fill -19 209 0 -14 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 207 19 -11 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill -10 203 19 -5 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -10 201 1 -3 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 2 -11 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 4 -7 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 1 -15 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 1 -15 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 2 -17 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 2 -17 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 1 -17 202 1 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 1 -17 203 1 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 1 -11 207 1 minecraft:andesite
execute if score #zs room matches 2 run fill -12 208 1 -11 208 1 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 1 -13 207 1 minecraft:stone
execute if score #zs room matches 2 run fill -14 208 1 -13 208 1 minecraft:podzol
execute if score #zs room matches 2 positioned -6 202 1 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned -13 201 16 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -5 201 17 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -12 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -5 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -13 201 9 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -13 209 1 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -12 209 1 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -7 201 15 run function rlk:room/prop/p_oak
execute if score #zs room matches 3 positioned -7 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -6 201 14 run function rlk:room/prop/p_grass
return 3
