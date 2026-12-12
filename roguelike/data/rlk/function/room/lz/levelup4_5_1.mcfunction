# 구역 건설 (levelup4_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 40 18 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 41 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 41 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 42 10 200 43 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 200 41 9 200 44 minecraft:gravel
execute if score #zs room matches 2 run fill 7 200 53 8 200 54 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 209 54 0 210 56 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 202 45 0 203 50 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 41 0 206 43 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 203 45 0 204 46 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 40 0 210 40 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 55 19 202 59 minecraft:andesite
execute if score #zs room matches 2 run fill 19 205 52 19 206 57 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 49 19 210 52 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 40 17 201 40 minecraft:copper_ore
execute if score #zs room matches 2 run fill 10 208 40 13 210 40 minecraft:tuff
execute if score #zs room matches 2 run fill 8 207 40 8 210 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 210 40 12 210 40 minecraft:tuff
execute if score #zs room matches 2 run fill 4 209 40 7 210 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 18 210 59 19 210 59 minecraft:tuff
execute if score #zs room matches 2 run fill 13 203 59 16 205 59 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 202 59 5 203 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 40 18 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 41 18 210 58 minecraft:air
execute if score #zs room matches 2 run fill 15 201 54 17 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 55 14 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 55 18 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 56 12 201 57 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 56 18 201 57 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 58 11 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 55 15 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 15 202 55 15 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 56 14 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 13 202 56 14 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 56 17 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 56 17 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 58 12 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 12 202 58 12 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 58 18 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 18 202 58 18 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 50 4 206 50 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 207 50 4 207 50 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 49 4 206 49 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 49 4 207 49 minecraft:tuff
execute if score #zs room matches 2 positioned 3 201 44 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 16 201 51 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 7 201 55 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned 4 201 58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 17 201 49 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned 6 201 51 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 6 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 18 205 58 minecraft:wall_torch[facing=north]
return 3
