# 구역 건설 (normal3_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 53 13 200 54 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 44 8 200 45 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 45 15 200 48 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 50 0 210 53 minecraft:tuff
execute if score #zs room matches 2 run fill 0 208 52 0 208 55 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 49 0 204 50 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 207 52 0 207 55 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 40 0 210 45 minecraft:tuff
execute if score #zs room matches 2 run fill 19 206 46 19 209 48 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 207 40 19 210 45 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 210 54 19 210 58 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 4 209 40 9 210 40 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 201 40 12 202 40 minecraft:coal_ore
execute if score #zs room matches 2 run fill 14 206 40 14 207 40 minecraft:andesite
execute if score #zs room matches 2 run fill 15 208 59 16 208 59 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 10 201 59 10 201 59 minecraft:deepslate
execute if score #zs room matches 2 run fill 15 201 59 17 202 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 4 201 54 5 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 55 4 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 55 11 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 56 3 201 56 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 56 11 201 56 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 57 2 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 57 12 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 55 5 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 55 5 202 56 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 56 4 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 56 4 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 56 10 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 56 10 202 56 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 57 3 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 57 3 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 57 11 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 10 202 57 11 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 57 9 202 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 203 57 9 203 58 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 44 4 206 45 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 207 44 4 207 45 minecraft:tuff
execute if score #zs room matches 2 positioned 3 203 58 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 16 201 44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 17 201 54 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 7 201 49 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 18 203 47 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 1 203 50 minecraft:wall_torch[facing=east]
return 3
