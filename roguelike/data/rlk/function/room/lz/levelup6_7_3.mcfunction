# 구역 건설 (levelup6_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 210 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 209 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -45 201 -3 -43 201 -2 minecraft:moss_block
execute if score #zs room matches 2 run fill -58 201 -17 -54 201 -15 minecraft:gravel
execute if score #zs room matches 2 run fill -45 201 -10 -43 201 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -49 201 -19 -47 201 -16 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 203 -17 -60 204 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 211 -17 -60 211 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 211 -12 -60 211 -11 minecraft:granite
execute if score #zs room matches 2 run fill -60 206 -9 -60 206 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -41 208 -10 -41 210 -5 minecraft:andesite
execute if score #zs room matches 2 run fill -41 210 -10 -41 211 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -41 204 -19 -41 207 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 202 -8 -41 203 -3 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -53 204 -20 -50 206 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -58 205 -20 -53 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -47 201 -20 -42 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -55 208 -20 -54 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -43 211 -20 -41 211 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -56 211 -1 -51 211 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -59 201 -1 -56 201 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -53 208 -1 -52 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -49 201 -1 -44 202 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -60 211 -20 -60 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 211 -20 -41 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -20 -42 211 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -1 -42 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -19 -42 211 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -45 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -46 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -13 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -8 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -2 -50 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -19 -42 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -17 -44 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -45 202 -14 -45 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -14 -43 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -14 -43 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -13 -42 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill -42 202 -13 -42 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 202 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -43 203 -17 -42 203 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -14 -42 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -42 203 -14 -42 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 -2 -46 207 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -48 208 -2 -46 208 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 -2 -49 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -49 208 -2 -49 208 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -45 202 -5 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -59 202 -9 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -43 204 -16 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -46 202 -13 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -48 202 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -55 202 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -53 202 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -50 202 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -59 202 -18 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -49 209 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -48 209 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -46 209 -2 minecraft:short_grass keep
return 3
