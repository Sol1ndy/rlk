# 구역 건설 (levelup7_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 7 200 -2 10 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 10 200 -4 12 200 -2 minecraft:cobblestone
execute if score #zs room matches 3 run fill 10 200 7 11 200 10 minecraft:deepslate
execute if score #zs room matches 3 run fill 15 200 -10 18 200 -9 minecraft:gravel
execute if score #zs room matches 3 run fill 0 201 -3 0 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 0 203 -20 0 204 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 205 -6 0 207 -2 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 209 -4 0 209 -3 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 209 -8 0 210 -3 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 208 -15 0 208 -15 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 -8 19 208 -3 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 -12 19 206 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 19 202 -17 19 203 -15 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 209 -12 19 210 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -9 19 206 -5 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 203 -8 19 205 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 206 -20 6 207 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 11 202 -20 16 202 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 11 203 -20 16 203 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 0 208 2 0 209 6 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 0 0 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 5 0 204 6 minecraft:andesite
execute if score #zs room matches 4 run fill 0 208 2 0 208 7 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 205 11 0 205 11 minecraft:tuff
execute if score #zs room matches 4 run fill 0 204 11 0 204 13 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 14 19 206 17 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 204 17 19 207 17 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 203 14 19 206 19 minecraft:tuff
execute if score #zs room matches 4 run fill 14 203 19 16 205 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 205 19 16 206 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 207 19 17 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill 7 208 19 10 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 19 3 210 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 205 19 9 207 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 5 201 -19 6 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -18 7 201 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -15 6 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -14 5 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -13 3 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -12 2 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -12 4 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 3 17 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 4 18 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 5 14 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 6 14 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -19 4 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -19 4 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -18 5 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 -18 5 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -14 3 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -14 3 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -13 2 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -13 2 202 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -8 4 206 -7 minecraft:stone
execute if score #zs room matches 4 run fill 3 207 -8 4 207 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 8 2 207 9 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 208 8 2 208 9 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -3 2 207 1 minecraft:stone
execute if score #zs room matches 4 run fill 1 208 -3 2 208 1 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 4 3 207 7 minecraft:stone
execute if score #zs room matches 4 run fill 1 208 4 3 208 7 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 8 3 207 9 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 8 3 208 9 minecraft:tuff
execute if score #zs room matches 4 positioned 18 201 -1 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 4 positioned 1 201 12 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 4 positioned 7 201 -6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 4 positioned 14 201 -17 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 4 positioned 8 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 8 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 12 202 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 3 203 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 8 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 4 201 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 run setblock 18 203 -18 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock 1 203 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 18 204 14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock 18 203 -5 minecraft:wall_torch[facing=west]
return 5
