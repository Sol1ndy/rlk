# 구역 건설 (normal5_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -13 200 21 -10 200 23 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 200 36 -15 200 38 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 23 -10 200 25 minecraft:deepslate
execute if score #zs room matches 3 run fill -13 200 23 -12 200 25 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 200 10 -14 200 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 208 13 -20 210 15 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 206 15 -20 209 19 minecraft:andesite
execute if score #zs room matches 3 run fill -20 207 8 -20 209 13 minecraft:andesite
execute if score #zs room matches 3 run fill -1 210 5 -1 210 8 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 201 1 -1 204 4 minecraft:tuff
execute if score #zs room matches 3 run fill -1 207 0 -1 210 1 minecraft:tuff
execute if score #zs room matches 3 run fill -1 207 6 -1 210 9 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 209 14 -1 209 15 minecraft:tuff
execute if score #zs room matches 3 run fill -2 204 0 -2 207 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -16 203 0 -12 204 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 202 0 -5 205 0 minecraft:tuff
execute if score #zs room matches 3 run fill -17 210 0 -16 210 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 204 32 -20 205 32 minecraft:andesite
execute if score #zs room matches 3 run fill -20 204 38 -20 206 38 minecraft:tuff
execute if score #zs room matches 3 run fill -20 206 26 -20 206 28 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 207 23 -20 209 28 minecraft:andesite
execute if score #zs room matches 3 run fill -1 208 38 -1 210 39 minecraft:iron_ore
execute if score #zs room matches 3 run fill -1 202 33 -1 204 37 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 209 29 -1 210 34 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 209 35 -1 209 39 minecraft:andesite
execute if score #zs room matches 3 run fill -14 202 39 -12 204 39 minecraft:iron_ore
execute if score #zs room matches 3 run fill -8 203 39 -6 203 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -5 210 39 -3 210 39 minecraft:andesite
execute if score #zs room matches 3 run fill -17 206 39 -13 206 39 minecraft:coal_ore
execute if score #zs room matches 3 run fill -7 204 39 -6 207 39 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 3 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 3 run fill -5 201 13 -2 201 23 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 14 -6 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 15 -13 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 15 -7 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 16 -15 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 24 -16 201 25 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 26 -18 201 26 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 28 -11 201 29 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 29 -14 201 29 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 29 -9 201 30 minecraft:tuff
execute if score #zs room matches 3 run fill -12 201 30 -12 201 38 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 30 -8 201 33 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 31 -9 201 31 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 32 -3 201 33 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 33 -2 201 38 minecraft:tuff
execute if score #zs room matches 3 run fill -3 201 34 -3 201 34 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 36 -10 201 38 minecraft:tuff
execute if score #zs room matches 3 run fill -11 201 37 -11 201 38 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 38 -13 201 38 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 16 -16 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -19 202 16 -16 202 23 minecraft:tuff
execute if score #zs room matches 3 run fill -11 201 30 -11 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -11 202 30 -11 202 36 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 31 -10 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -10 202 31 -10 202 35 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 32 -9 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -9 202 32 -9 202 38 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 34 -4 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -8 202 34 -4 202 38 minecraft:tuff
execute if score #zs room matches 3 run fill -3 201 35 -3 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -3 202 35 -3 202 38 minecraft:tuff
execute if score #zs room matches 3 positioned -2 202 20 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -8 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -12 201 25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned -13 201 11 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -6 202 32 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -17 201 34 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned -2 201 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -14 201 37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -8 201 23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -16 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -5 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -18 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -9 201 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -18 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -2 203 24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -2 204 18 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -2 203 6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -19 203 31 minecraft:wall_torch[facing=east]
return 4
