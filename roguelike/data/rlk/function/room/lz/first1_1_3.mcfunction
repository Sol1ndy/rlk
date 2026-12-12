# 구역 건설 (first1_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -12 4 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -16 0 210 -14 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 -16 0 206 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 -16 0 209 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 -1 0 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 203 -12 0 204 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -11 0 203 -7 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 -12 19 206 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 -12 19 205 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 210 -20 16 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 7 209 -20 10 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 13 208 -20 14 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 2 207 -20 7 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 15 209 -20 16 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 206 -1 13 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 9 209 -1 14 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 16 209 -1 17 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 210 -1 12 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -4 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -4 14 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 13 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 13 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -3 6 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -3 6 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -3 13 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -3 13 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -3 11 202 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -3 11 203 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 -12 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 6 203 -3 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 8 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 6 203 -4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 3 201 -12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 10 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 16 201 -14 run function rlk:room/prop/p_oak
return 3
