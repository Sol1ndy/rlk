# 구역 건설 (levelup7_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 56 200 50 57 200 53 minecraft:packed_mud
execute if score #zs room matches 2 run fill 46 200 55 49 200 57 minecraft:packed_mud
execute if score #zs room matches 2 run fill 45 200 55 48 200 58 minecraft:gravel
execute if score #zs room matches 2 run fill 59 206 50 59 206 55 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 209 46 59 210 49 minecraft:tuff
execute if score #zs room matches 2 run fill 59 208 53 59 210 53 minecraft:andesite
execute if score #zs room matches 2 run fill 41 210 40 45 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 208 40 46 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 40 40 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 50 210 40 54 210 40 minecraft:tuff
execute if score #zs room matches 2 run fill 54 209 59 56 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 210 59 51 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:podzol
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:dirt
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:dirt
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:podzol
execute if score #zs room matches 2 positioned 54 201 41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 47 201 44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 53 201 52 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 55 203 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 54 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 42 201 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 56 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 58 202 51 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 56 201 58 run function rlk:room/prop/i_petal
return 3
