# 구역 건설 (levelup0_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 208 18 minecraft:air
execute if score #zs room matches 2 run fill 41 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 54 200 1 57 200 3 minecraft:moss_block
execute if score #zs room matches 2 run fill 45 200 17 48 200 18 minecraft:packed_mud
execute if score #zs room matches 2 run fill 49 200 15 50 200 17 minecraft:gravel
execute if score #zs room matches 2 run fill 40 210 8 40 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 208 14 40 210 17 minecraft:calcite
execute if score #zs room matches 2 run fill 40 210 14 40 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 205 2 59 207 5 minecraft:andesite
execute if score #zs room matches 2 run fill 59 204 8 59 207 8 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 2 59 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 204 13 59 205 15 minecraft:andesite
execute if score #zs room matches 2 run fill 54 210 0 55 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 45 209 0 49 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 208 0 49 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill 56 210 19 57 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 210 19 47 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 210 19 48 210 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 56 205 19 57 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 1 58 210 18 minecraft:air
execute if score #zs room matches 2 run fill 55 201 7 58 201 9 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 10 55 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 10 58 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 14 56 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 10 57 201 11 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 10 57 202 11 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 11 58 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 11 58 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 12 56 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 56 202 12 56 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 14 57 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 57 202 14 57 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 18 58 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 18 58 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 12 57 202 13 minecraft:dirt
execute if score #zs room matches 2 run fill 57 203 12 57 203 13 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 13 58 202 17 minecraft:dirt
execute if score #zs room matches 2 run fill 58 203 13 58 203 17 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 7 44 205 8 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 43 206 7 44 206 8 minecraft:podzol
execute if score #zs room matches 2 positioned 41 201 11 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned 43 201 4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 44 201 12 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 44 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 50 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 44 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 56 203 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 44 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 51 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 47 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 44 207 7 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 44 207 8 minecraft:cherry_leaves[persistent=true] keep
return 3
