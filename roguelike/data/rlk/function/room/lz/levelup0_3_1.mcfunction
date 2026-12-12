# 구역 건설 (levelup0_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 -4 50 200 -3 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 210 -2 40 210 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 40 203 -12 40 203 -7 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 -15 40 201 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 201 -2 40 203 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 208 -4 40 208 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 207 -12 59 207 -12 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 202 -17 59 204 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 205 -11 59 206 -8 minecraft:andesite
execute if score #zs room matches 2 run fill 59 201 -7 59 201 -4 minecraft:iron_ore
execute if score #zs room matches 2 run fill 43 209 -20 48 210 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 49 206 -20 50 207 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 54 207 -20 56 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 40 201 -1 42 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 46 210 -1 50 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 41 201 -1 44 202 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 56 201 -19 58 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 -18 55 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -17 56 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 52 201 -15 54 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -14 55 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 -7 56 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -6 58 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -17 58 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 202 -17 58 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -16 56 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 55 202 -16 56 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 -14 56 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 56 202 -14 56 202 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -13 58 202 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 203 -13 58 203 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 53 201 -17 54 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 53 208 -17 54 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 49 201 -19 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned 55 202 -11 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 55 202 -14 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 44 201 -6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 43 201 -2 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 58 205 -15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 46 203 -19 minecraft:wall_torch[facing=south]
return 3
