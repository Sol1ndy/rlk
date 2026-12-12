# 구역 건설 (levelup8_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -18 200 11 -15 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 4 200 10 6 200 12 minecraft:cobblestone
execute if score #zs room matches 3 run fill 10 200 7 13 200 9 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -16 200 12 -13 200 13 minecraft:gravel
execute if score #zs room matches 3 run fill 10 200 5 13 200 6 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 204 7 -20 206 9 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 207 16 -20 209 18 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 206 13 -20 208 16 minecraft:copper_ore
execute if score #zs room matches 3 run fill -15 209 0 -12 210 0 minecraft:andesite
execute if score #zs room matches 3 run fill -1 201 0 -1 201 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill -7 204 0 -6 207 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -11 204 19 -6 206 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -10 205 19 -6 208 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -12 203 19 -12 204 19 minecraft:andesite
execute if score #zs room matches 4 run fill -12 209 19 -9 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 204 19 -17 206 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 208 1 19 208 5 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 209 7 19 210 9 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 204 0 19 204 1 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 206 10 19 208 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 1 19 208 5 minecraft:coal_ore
execute if score #zs room matches 4 run fill 11 206 0 16 209 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 206 0 4 209 0 minecraft:andesite
execute if score #zs room matches 4 run fill 13 208 0 18 209 0 minecraft:andesite
execute if score #zs room matches 4 run fill 13 203 19 17 203 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 19 5 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 210 19 19 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill 3 210 19 7 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -14 201 1 -11 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 1 -6 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 2 -13 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 2 -5 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 3 -14 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 3 -5 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 4 -4 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 5 -7 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 5 -5 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -6 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 10 15 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 11 -5 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 11 16 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 12 -6 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 14 13 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 15 -8 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 15 1 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 15 7 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 16 1 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 16 17 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 18 0 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 18 8 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 18 16 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 1 -10 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -10 202 1 -10 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 2 -11 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 2 -11 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 2 -8 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -9 202 2 -8 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 3 -13 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -13 202 3 -13 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 3 -7 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -7 202 3 -7 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 5 -6 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 5 -6 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 12 15 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 12 15 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 13 16 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 13 16 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 14 -6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 14 -6 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 15 -7 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -7 202 15 -7 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 15 -5 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 15 -5 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 15 13 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 15 13 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 16 -1 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 16 -1 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 16 9 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 16 9 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 16 15 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 16 15 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 18 -2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 18 -2 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 18 11 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 18 11 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 18 14 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 18 14 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 15 15 202 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 203 15 15 203 15 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 16 14 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 203 16 14 203 17 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 18 12 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 203 18 12 203 18 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 12 18 207 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 17 208 12 18 208 13 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 17 -6 207 17 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 208 17 -6 208 17 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 14 18 207 15 minecraft:stone
execute if score #zs room matches 4 run fill 17 208 14 18 208 15 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 17 -7 207 18 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 17 -7 208 18 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 18 -6 207 18 minecraft:stone
execute if score #zs room matches 4 run fill -6 208 18 -6 208 18 minecraft:tuff
execute if score #zs room matches 4 positioned 10 201 3 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 4 positioned -12 203 3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned -9 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -5 202 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 16 201 2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -13 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 15 204 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 7 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock 15 205 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -4 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 5 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 7 203 1 minecraft:wall_torch[facing=south]
return 5
