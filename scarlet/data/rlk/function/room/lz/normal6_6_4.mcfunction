# 구역 건설 (normal6_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 -19 49 200 -16 minecraft:packed_mud
execute if score #zs room matches 2 run fill 40 210 -15 40 210 -14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 -10 40 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 209 -7 40 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 203 -18 59 203 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 201 -5 59 210 -5 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 208 -16 59 210 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 207 -9 59 210 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 204 -20 47 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 55 209 -20 58 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 202 -20 48 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 49 201 -1 49 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 52 202 -1 53 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 52 203 -1 54 206 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 49 207 -1 54 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 48 203 -1 52 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 57 201 -12 58 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -11 56 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -9 55 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -5 54 201 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -4 56 201 -3 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -3 58 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -9 56 201 -5 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 -9 56 202 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -4 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -4 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 -11 58 207 -9 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 57 208 -11 58 208 -9 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 -6 run function rlk:room/prop/i_house_a
execute if score #zs room matches 2 positioned 55 201 -12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 44 201 -14 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 49 201 -5 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned 54 202 -5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 41 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 41 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 54 201 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 54 201 -2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 43 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 51 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 45 201 -3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 58 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 46 201 -11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 57 209 -10 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 57 209 -9 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 58 209 -9 minecraft:short_grass keep
return 3
