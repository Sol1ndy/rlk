# 구역 건설 (root3_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -15 200 -8 -12 200 -7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 200 -9 -3 200 -8 minecraft:gravel
execute if score #zs room matches 3 run fill -2 200 -10 2 200 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -14 200 -10 -12 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 205 -12 -20 206 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 -7 -20 210 -3 minecraft:andesite
execute if score #zs room matches 3 run fill -20 207 -5 -20 208 -4 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 204 -9 -20 204 -5 minecraft:andesite
execute if score #zs room matches 3 run fill -14 201 -20 -10 203 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 -20 -7 201 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -14 203 -20 -11 203 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill -15 204 -20 -10 205 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill -10 209 -20 -5 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -19 209 -1 -15 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -18 207 -1 -16 207 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 203 -1 -1 203 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -13 206 -1 -9 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -7 206 -1 -6 208 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 210 -7 19 210 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 209 -11 19 209 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 -12 19 210 -7 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 204 -16 19 207 -13 minecraft:tuff
execute if score #zs room matches 3 run fill 19 204 -20 19 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 203 -20 14 206 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 1 210 -20 3 210 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 209 -20 13 209 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill 8 201 -20 12 201 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 12 201 -20 12 201 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 11 208 -1 15 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 5 203 -1 7 203 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 7 202 -1 11 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 201 -19 -9 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -19 -1 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -19 9 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -19 18 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -18 8 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 -18 18 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -17 17 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -16 -18 201 -14 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 -16 -9 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -16 3 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 13 201 -16 13 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -15 12 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 -14 -15 201 -12 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -13 -18 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -19 16 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 10 202 -19 16 202 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -18 9 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 9 202 -18 9 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -18 17 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 17 202 -18 17 202 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -17 13 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 10 202 -17 13 202 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -16 12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 10 202 -16 12 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 -19 3 206 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill 3 207 -19 3 207 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -19 2 206 -17 minecraft:stone
execute if score #zs room matches 3 run fill 0 207 -19 2 207 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 -18 3 206 -17 minecraft:stone
execute if score #zs room matches 3 run fill 3 207 -18 3 207 -17 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 -16 -16 207 -15 minecraft:stone
execute if score #zs room matches 3 run fill -17 208 -16 -16 208 -15 minecraft:tuff
execute if score #zs room matches 3 positioned -7 201 -17 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -3 201 -3 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 3 positioned 11 203 -17 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned -4 201 -16 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 3 positioned 16 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -18 202 -19 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 15 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 3 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -9 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -13 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 10 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 0 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock 5 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 18 204 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -8 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 13 203 -2 minecraft:wall_torch[facing=north]
return 4
