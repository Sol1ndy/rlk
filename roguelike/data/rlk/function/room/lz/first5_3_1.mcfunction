# 구역 건설 (first5_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 10 200 -8 13 200 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 209 -14 0 210 -12 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 206 -8 0 207 -5 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 204 -12 0 207 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 -15 19 210 -14 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 -14 19 207 -11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 201 -20 19 202 -17 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 210 -12 19 210 -11 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 201 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 202 -20 19 202 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 5 209 -20 8 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 13 204 -20 15 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 13 206 -20 18 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 4 210 -1 7 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 208 -1 9 209 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 8 202 -1 9 203 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 3 206 -1 7 208 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 209 -1 6 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 6 201 -19 6 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -19 10 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -18 10 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -9 17 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -8 18 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -7 15 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -6 16 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -2 18 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -19 8 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -19 8 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -18 9 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 9 202 -18 9 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -17 7 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -7 18 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -7 18 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -6 18 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 -6 18 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -17 9 207 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 208 -17 9 208 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -12 18 207 -11 minecraft:deepslate
execute if score #zs room matches 3 run fill 17 208 -12 18 208 -11 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -17 8 207 -16 minecraft:stone
execute if score #zs room matches 3 run fill 8 208 -17 8 208 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -15 18 207 -13 minecraft:stone
execute if score #zs room matches 3 run fill 17 208 -15 18 208 -13 minecraft:tuff
execute if score #zs room matches 3 run fill 0 186 -20 4 199 -13 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 186 -19 3 186 -14 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 187 -19 3 188 -14 minecraft:lava
execute if score #zs room matches 3 run fill 1 189 -19 3 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 18 202 -2 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned 1 201 -5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned 14 201 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 15 201 -13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 18 203 -18 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 10 204 -19 minecraft:wall_torch[facing=south]
return 4
