# 구역 건설 (levelup1_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -1 200 8 3 200 11 minecraft:gravel
execute if score #zs room matches 3 run fill -4 200 7 -1 200 9 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 209 13 -20 210 14 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 209 13 -20 209 13 minecraft:tuff
execute if score #zs room matches 3 run fill -20 206 7 -20 207 12 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 202 4 -20 202 8 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 7 -20 208 9 minecraft:tuff
execute if score #zs room matches 3 run fill -4 203 0 -1 206 0 minecraft:andesite
execute if score #zs room matches 3 run fill -14 204 0 -12 205 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -16 201 0 -11 204 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -17 206 0 -12 208 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill -7 208 19 -6 209 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -13 204 19 -8 207 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -4 209 19 -4 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 16 19 207 17 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 9 19 208 10 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 205 10 19 205 14 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 14 19 208 17 minecraft:andesite
execute if score #zs room matches 4 run fill 7 205 0 9 206 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 3 207 0 7 210 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill 14 207 0 14 210 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 207 0 2 207 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 13 202 0 17 205 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 1 205 19 3 205 19 minecraft:tuff
execute if score #zs room matches 4 run fill 2 210 19 7 210 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 7 202 19 11 202 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -12 201 1 -6 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 1 6 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 2 -11 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 2 -5 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 2 0 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 2 7 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 3 -12 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 3 -5 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 3 -1 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 3 8 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 4 -13 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 4 -4 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 5 -7 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 5 4 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 5 6 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -5 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 6 5 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 8 -15 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 9 -17 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 9 -6 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 10 -18 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 10 -15 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 11 -19 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 14 -8 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 15 -8 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 16 -19 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 16 -9 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 18 -18 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 18 -10 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 2 -8 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -10 202 2 -8 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 2 5 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 2 5 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 3 -11 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 3 -11 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 3 -7 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -8 202 3 -7 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 3 0 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 0 202 3 0 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 3 6 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 3 6 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 4 -12 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 4 -12 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 4 -6 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 4 -6 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 5 5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 5 5 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 10 -16 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 10 -16 202 10 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 11 -18 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 11 -18 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 13 -19 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 13 -19 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 13 -16 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 13 -16 202 13 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 14 -15 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 14 -15 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 15 -9 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 15 -9 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 16 -17 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 16 -17 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 16 -10 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 16 -10 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 17 -16 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 17 -16 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 17 -12 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 17 -12 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 18 -13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 18 -13 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 18 -11 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 18 -11 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 13 -17 202 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 203 13 -17 203 15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 14 -16 202 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 203 14 -16 203 16 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 15 -15 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 203 15 -15 203 17 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 16 -12 202 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 203 16 -12 203 16 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 17 -13 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 203 17 -13 203 17 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 18 2 205 18 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 206 18 2 206 18 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 3 -10 207 3 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 208 3 -10 208 3 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 3 -9 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 3 -9 208 4 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 4 -10 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 4 -10 208 4 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 11 -16 207 12 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 11 -16 208 12 minecraft:tuff
execute if score #zs room matches 4 positioned 11 201 14 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 4 positioned -14 202 4 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned -6 201 14 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 4 positioned -17 201 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 8 201 18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -5 202 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -6 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -9 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -14 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock -19 203 3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -19 204 18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -19 203 9 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -11 205 18 minecraft:wall_torch[facing=north]
return 5
