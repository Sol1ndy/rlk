# 구역 건설 (levelup9_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -9 200 11 -5 200 12 minecraft:deepslate
execute if score #zs room matches 3 run fill 3 200 5 6 200 7 minecraft:deepslate
execute if score #zs room matches 3 run fill 7 200 15 8 200 16 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 15 200 11 16 200 14 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 202 14 -20 203 19 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 2 -20 210 4 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 204 14 -20 205 14 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 204 17 -20 204 18 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -15 206 0 -14 206 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill -18 207 0 -14 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill -10 204 0 -7 204 0 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 210 0 -2 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -19 209 19 -19 210 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -6 207 19 -3 210 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -6 206 19 -1 207 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -8 203 19 -6 204 19 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 8 19 207 10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 2 19 207 7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 4 19 205 9 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 210 1 19 210 4 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 208 5 19 209 9 minecraft:tuff
execute if score #zs room matches 4 run fill 5 202 0 10 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill 16 208 0 19 210 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill 12 209 0 13 210 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 207 0 11 208 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 3 204 0 6 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 7 204 0 8 205 0 minecraft:tuff
execute if score #zs room matches 4 run fill 4 202 19 7 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 201 19 3 203 19 minecraft:andesite
execute if score #zs room matches 4 run fill 15 204 19 19 204 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 205 19 11 207 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 6 205 19 10 207 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -7 201 1 -7 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 1 15 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 2 -8 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 2 12 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 2 16 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 3 -9 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 3 1 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 3 17 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 4 18 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 5 -7 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 5 0 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 5 13 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -5 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 6 14 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 8 15 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 14 -8 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 15 -12 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 16 -13 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 17 -9 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 18 -14 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 1 -3 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 1 -3 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 2 -7 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -7 202 2 -7 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 3 -8 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -8 202 3 -8 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 3 0 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -1 202 3 0 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 3 15 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 3 15 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 4 -2 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 4 -2 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 4 12 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 4 12 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 4 16 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 4 16 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 5 -5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 5 -5 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 5 15 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 5 15 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 6 15 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 6 15 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 15 -10 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 15 -10 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 16 -12 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 16 -12 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 3 -2 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 203 3 -2 203 3 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 4 -5 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 203 4 -5 203 4 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 16 18 206 16 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 207 16 18 207 16 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 14 18 206 15 minecraft:stone
execute if score #zs room matches 4 run fill 17 207 14 18 207 15 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 16 17 206 16 minecraft:stone
execute if score #zs room matches 4 run fill 17 207 16 17 207 16 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 1 -1 207 1 minecraft:deepslate
execute if score #zs room matches 4 run fill -2 208 1 -1 208 1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 2 2 207 2 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 208 2 2 208 2 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 1 2 207 1 minecraft:stone
execute if score #zs room matches 4 run fill 0 208 1 2 208 1 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 2 -1 207 2 minecraft:stone
execute if score #zs room matches 4 run fill -2 208 2 -1 208 2 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 4 run fill 10 208 3 11 208 4 minecraft:tuff
execute if score #zs room matches 4 positioned 0 201 16 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned -9 202 16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned -12 202 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 8 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 9 201 5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 18 201 9 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned 1 202 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock -19 206 13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 17 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 15 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -19 204 2 minecraft:wall_torch[facing=east]
return 5
