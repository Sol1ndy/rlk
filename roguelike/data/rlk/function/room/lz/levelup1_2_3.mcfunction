# 구역 건설 (levelup1_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 31 200 7 32 200 8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 25 200 12 27 200 13 minecraft:gravel
execute if score #zs room matches 2 run fill 20 205 16 20 208 18 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 201 8 20 202 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 205 6 20 205 6 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 20 209 12 20 210 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 209 15 20 209 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 204 11 20 204 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 39 203 17 39 205 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 11 39 210 15 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 207 14 39 210 14 minecraft:granite
execute if score #zs room matches 2 run fill 39 209 12 39 210 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 210 1 39 210 3 minecraft:andesite
execute if score #zs room matches 2 run fill 23 201 0 25 202 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 30 207 0 31 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 38 210 0 39 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 201 19 25 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 25 209 19 27 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 24 205 19 24 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 35 201 6 38 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 7 35 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 7 38 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 13 38 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 14 36 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 7 36 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 7 36 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 37 201 8 38 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 37 202 8 38 202 12 minecraft:podzol
execute if score #zs room matches 2 positioned 26 201 16 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 36 201 3 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 32 201 16 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 35 202 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 29 201 3 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 34 201 3 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 26 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 32 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 24 201 5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 23 201 3 run function rlk:room/prop/p_oak
return 3
