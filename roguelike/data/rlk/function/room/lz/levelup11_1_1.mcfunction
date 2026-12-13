# 구역 건설 (levelup11_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 4 200 0 5 200 3 minecraft:cobblestone
execute if score #zs room matches 3 run fill 9 200 7 13 200 8 minecraft:deepslate
execute if score #zs room matches 3 run fill 7 200 -10 10 200 -7 minecraft:deepslate
execute if score #zs room matches 3 run fill 13 200 1 15 200 2 minecraft:deepslate
execute if score #zs room matches 3 run fill 14 200 -19 15 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 209 -4 0 209 -2 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 0 201 -17 0 204 -17 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 206 -7 0 209 -4 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 210 -16 0 210 -13 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 208 -18 0 210 -18 minecraft:andesite
execute if score #zs room matches 3 run fill 0 203 -19 0 204 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 207 -19 19 208 -14 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 205 -13 19 207 -13 minecraft:andesite
execute if score #zs room matches 3 run fill 19 204 -11 19 206 -11 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 201 -15 19 204 -14 minecraft:andesite
execute if score #zs room matches 3 run fill 10 203 -20 14 205 -20 minecraft:andesite
execute if score #zs room matches 3 run fill 3 208 -20 5 208 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 5 204 -20 5 207 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 8 201 -20 13 204 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 210 11 0 210 13 minecraft:tuff
execute if score #zs room matches 3 run fill 0 207 2 0 207 3 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 204 8 0 207 11 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 203 8 0 204 13 minecraft:andesite
execute if score #zs room matches 3 run fill 0 202 4 0 203 8 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 208 17 19 208 17 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 208 3 19 210 3 minecraft:tuff
execute if score #zs room matches 3 run fill 19 208 16 19 208 17 minecraft:andesite
execute if score #zs room matches 3 run fill 19 203 6 19 206 9 minecraft:andesite
execute if score #zs room matches 3 run fill 19 204 1 19 205 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill 12 205 19 13 207 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill 12 205 19 13 207 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 202 19 5 204 19 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 6 201 -19 6 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 12 201 -19 12 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -18 5 201 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 13 201 -18 13 201 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -17 4 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -17 14 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -15 13 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -12 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -10 5 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 -9 4 201 -3 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 -8 2 201 -4 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 -6 1 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -6 9 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -5 8 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 7 18 201 8 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 9 14 201 11 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 11 18 201 11 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -19 11 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 7 202 -19 11 202 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -18 6 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 6 202 -18 6 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 12 201 -18 12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 12 202 -18 12 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -17 5 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 5 202 -17 5 202 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 13 201 -17 13 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 13 202 -17 13 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -16 11 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 7 202 -16 11 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 9 18 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 15 202 9 18 202 10 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -17 11 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 7 203 -17 11 203 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 6 4 205 7 minecraft:stone
execute if score #zs room matches 3 run fill 3 206 6 4 206 7 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 -19 18 207 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill 18 208 -19 18 208 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 -18 18 207 -14 minecraft:stone
execute if score #zs room matches 3 run fill 18 208 -18 18 208 -14 minecraft:tuff
execute if score #zs room matches 3 positioned 3 202 -5 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned 1 201 4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 16 201 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 5 203 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 4 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 5 202 -4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 10 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 14 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 9 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock 1 203 2 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 18 203 5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 1 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 1 203 -12 minecraft:wall_torch[facing=east]
return 4
