# 구역 건설 (first0_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 4 -8 200 7 minecraft:gravel
execute if score #zs room matches 2 run fill -14 200 10 -13 200 13 minecraft:gravel
execute if score #zs room matches 2 run fill -20 203 12 -20 206 13 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 14 -20 210 18 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 11 -20 210 11 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 3 -20 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 1 -20 210 2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 210 11 -1 210 16 minecraft:granite
execute if score #zs room matches 2 run fill -1 208 14 -1 208 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 206 9 -1 209 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 210 13 -1 210 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -11 210 0 -6 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 203 0 -15 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 0 -19 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -13 209 0 -8 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 210 19 -7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 208 19 -15 209 19 minecraft:granite
execute if score #zs room matches 2 run fill -12 203 19 -8 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill -15 210 19 -10 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 209 19 -17 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -17 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -12 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -19 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 6 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 14 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 15 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 16 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 16 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 15 minecraft:andesite
execute if score #zs room matches 2 run fill -17 208 14 -16 208 15 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 3 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -4 201 13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -19 202 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 202 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -17 202 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -4 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -10 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -18 202 12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -17 209 14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 209 14 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -16 209 15 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -6 201 16 run function rlk:room/prop/p_birch
return 3
