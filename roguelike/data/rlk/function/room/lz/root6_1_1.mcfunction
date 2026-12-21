# 구역 건설 (root6_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -17 200 -14 -15 200 -13 minecraft:deepslate
execute if score #zs room matches 3 run fill -18 200 15 -15 200 18 minecraft:gravel
execute if score #zs room matches 3 run fill -10 200 -9 -7 200 -7 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 202 -4 -20 205 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 205 -15 -20 205 -11 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 206 -17 -20 206 -14 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 201 -15 -20 204 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -20 207 -8 -20 208 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -20 205 -20 -20 208 -19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 -11 -1 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -1 205 -5 -1 208 -2 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 -8 -1 210 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -18 -1 210 -14 minecraft:iron_ore
execute if score #zs room matches 4 run fill -14 203 -20 -11 205 -20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -9 204 -20 -7 205 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -19 203 -20 -19 203 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 -20 -17 202 -20 minecraft:andesite
execute if score #zs room matches 4 run fill -16 205 -20 -11 207 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 202 5 -20 203 8 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 209 3 -20 210 4 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 9 -20 210 11 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 205 12 -20 208 12 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 5 -20 207 5 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 208 10 -20 210 15 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 206 2 -1 206 6 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 3 -1 201 6 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 205 8 -1 206 11 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 203 11 -1 205 11 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 208 15 -1 210 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 210 17 -1 210 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -7 202 19 -6 202 19 minecraft:andesite
execute if score #zs room matches 4 run fill -14 205 19 -9 206 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 208 19 -16 209 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 206 19 -8 206 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -14 204 19 -12 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -7 -16 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -6 -14 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -5 -13 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -4 -15 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -1 -4 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 0 -5 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 0 -2 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 1 -2 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 4 -16 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 5 -17 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 5 -6 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -6 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 7 -2 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 8 -3 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 9 -4 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -6 -17 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -6 -17 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -5 -15 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 -5 -15 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -4 -16 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -4 -16 202 3 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 1 -3 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 1 -3 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 2 -2 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -2 202 2 -2 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 3 -17 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 3 -17 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 5 -5 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 5 -5 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -5 -18 202 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 203 -5 -18 203 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -4 -17 202 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 203 -4 -17 203 2 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 -6 -2 205 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill -2 206 -6 -2 206 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 7 -16 205 8 minecraft:deepslate
execute if score #zs room matches 4 run fill -17 206 7 -16 206 8 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 -4 -2 205 -3 minecraft:stone
execute if score #zs room matches 4 run fill -2 206 -4 -2 206 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 0 -18 207 1 minecraft:deepslate
execute if score #zs room matches 4 run fill -19 208 0 -18 208 1 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 2 -18 207 5 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 2 -18 208 5 minecraft:tuff
execute if score #zs room matches 4 positioned -6 201 14 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 4 positioned -17 202 -7 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned -5 201 -2 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned -4 201 -11 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 4 positioned -14 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -16 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -17 202 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -18 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -4 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock -9 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -2 203 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock -19 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -2 205 -18 minecraft:wall_torch[facing=west]
return 5
