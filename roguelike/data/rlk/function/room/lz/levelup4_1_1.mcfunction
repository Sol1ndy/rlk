# 구역 건설 (levelup4_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 9 200 -13 12 200 -12 minecraft:deepslate
execute if score #zs room matches 3 run fill 10 200 -13 12 200 -10 minecraft:gravel
execute if score #zs room matches 3 run fill 7 200 -16 8 200 -14 minecraft:gravel
execute if score #zs room matches 3 run fill -20 206 -13 -20 207 -9 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 204 -10 -20 204 -5 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 202 -7 -20 205 -2 minecraft:andesite
execute if score #zs room matches 3 run fill -20 201 -14 -20 201 -9 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 -8 -20 210 -6 minecraft:deepslate
execute if score #zs room matches 3 run fill -7 201 -20 -7 201 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -15 203 -20 -11 206 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 208 -20 -4 209 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -8 207 -20 -3 208 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -11 207 -20 -6 209 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -15 210 -20 -10 210 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -14 203 -1 -9 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -4 207 -1 -1 207 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -9 205 -1 -7 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 19 207 -16 19 209 -12 minecraft:andesite
execute if score #zs room matches 3 run fill 19 209 -10 19 210 -5 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 203 -20 19 205 -15 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 206 -9 19 209 -7 minecraft:andesite
execute if score #zs room matches 3 run fill 19 201 -11 19 202 -6 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 209 -11 19 210 -8 minecraft:andesite
execute if score #zs room matches 3 run fill 8 205 -20 11 206 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 13 208 -20 17 210 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 2 208 -20 6 209 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 6 210 -20 6 210 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 7 205 -20 11 206 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 3 209 -20 3 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 5 207 -1 10 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -1 8 201 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill 3 207 -1 6 209 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -18 -19 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -17 -8 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -15 -9 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -14 -15 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -10 5 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -7 -19 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -6 -16 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -6 11 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -5 4 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -5 11 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -4 -4 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -3 -5 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -3 10 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -2 -4 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -19 -13 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 -19 -13 202 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -18 -16 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -18 -16 202 -18 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -17 -17 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -17 -17 202 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -17 -9 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -17 -9 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -16 -18 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -16 -18 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -16 -12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 -16 -12 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -15 -19 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -15 -19 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -15 -15 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 -15 -15 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -14 -16 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -14 -16 202 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -9 -19 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -9 -19 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -8 -17 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -8 -17 202 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -5 10 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 -5 10 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 -4 4 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 -4 4 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -4 10 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 -4 10 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -3 -3 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 -3 -3 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -3 9 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 -3 9 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 -2 -3 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 -2 -3 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -2 8 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 -2 8 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -18 -13 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 203 -18 -13 203 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -17 -16 202 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 203 -17 -16 203 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -17 -12 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 203 -17 -12 203 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -16 -17 202 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 203 -16 -17 203 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -16 -15 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 203 -16 -15 203 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -15 -18 202 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 203 -15 -18 203 -9 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -14 -19 202 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 203 -14 -19 203 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -4 8 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 203 -4 8 203 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 -3 4 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -2 203 -3 4 203 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -17 11 206 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill 10 207 -17 11 207 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -19 -7 207 -19 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 208 -19 -7 208 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -19 5 207 -19 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 208 -19 5 208 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -19 -10 207 -18 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -19 -10 208 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -19 2 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 2 208 -19 2 208 -17 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -19 7 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 6 208 -19 7 208 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -18 -7 207 -18 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 -18 -7 208 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -18 5 207 -17 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -18 5 208 -17 minecraft:tuff
execute if score #zs room matches 4 positioned -5 201 -10 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 4 positioned -19 204 -12 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned 6 204 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -10 203 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -19 204 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -8 201 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -2 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -6 201 -13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -15 202 -7 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 run setblock 0 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 16 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 3 206 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 18 205 -14 minecraft:wall_torch[facing=west]
return 5
