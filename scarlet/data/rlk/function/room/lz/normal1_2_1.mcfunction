# 구역 건설 (normal1_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 17 200 3 18 200 4 minecraft:gravel
execute if score #zs room matches 4 run fill 12 200 24 14 200 26 minecraft:gravel
execute if score #zs room matches 4 run fill 5 200 37 6 200 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 200 10 11 200 12 minecraft:gravel
execute if score #zs room matches 4 run fill 12 200 27 15 200 29 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 206 3 -20 208 6 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 13 -20 210 15 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 208 2 -20 210 3 minecraft:copper_ore
execute if score #zs room matches 4 run fill -16 204 0 -11 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill -6 208 0 -1 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -13 208 0 -9 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill -12 210 19 -12 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill -11 203 19 -8 206 19 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 19 -16 201 19 minecraft:andesite
execute if score #zs room matches 4 run fill -6 201 19 -4 204 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 207 19 -14 207 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -17 203 19 -15 203 19 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 17 19 207 17 minecraft:andesite
execute if score #zs room matches 4 run fill 19 208 4 19 210 7 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 17 19 210 18 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 5 206 0 6 208 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 205 0 3 205 0 minecraft:tuff
execute if score #zs room matches 4 run fill 13 209 0 14 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill 0 202 21 0 204 22 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 202 34 0 202 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 34 0 206 35 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 25 0 210 26 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 209 36 19 210 37 minecraft:tuff
execute if score #zs room matches 4 run fill 19 210 32 19 210 32 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 26 19 207 30 minecraft:tuff
execute if score #zs room matches 4 run fill 5 208 39 8 210 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 205 39 13 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 202 39 13 205 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill 6 206 39 9 207 39 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 39 1 210 39 minecraft:andesite
execute if score #zs room matches 4 run fill 10 207 39 14 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -12 201 3 -10 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 4 3 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 5 -8 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 5 0 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 6 5 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 7 -8 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 7 2 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 8 1 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 8 5 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 9 -12 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 9 -1 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 9 2 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 9 4 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 10 -3 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 10 -1 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 13 -11 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 13 -4 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 13 -1 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 14 -5 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 15 11 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 16 10 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 17 1 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 17 9 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 17 15 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 18 2 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 18 8 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 18 12 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 18 16 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 19 7 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 19 11 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 19 17 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 20 6 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 4 -11 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 4 -11 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 7 -9 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 7 -9 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 9 -10 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 9 -10 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 9 -8 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 202 9 -8 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 10 -5 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 202 10 -5 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 10 4 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 10 4 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 11 2 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 11 2 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 12 1 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 12 1 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 12 4 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 12 4 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 13 -10 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 13 -10 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 13 -6 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 202 13 -6 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 15 5 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 15 5 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 16 2 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 16 2 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 16 9 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 16 9 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 17 3 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 17 3 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 17 8 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 17 8 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 18 7 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 18 7 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 26 4 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 26 4 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 4 -12 201 4 minecraft:stone
execute if score #zs room matches 5 run fill -12 202 4 -12 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 4 -10 201 4 minecraft:stone
execute if score #zs room matches 5 run fill -10 202 4 -10 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 26 3 201 26 minecraft:stone
execute if score #zs room matches 5 run fill 3 202 26 3 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 26 5 201 26 minecraft:stone
execute if score #zs room matches 5 run fill 5 202 26 5 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 12 3 202 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 203 12 3 203 16 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 13 2 202 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 203 13 2 203 15 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 15 4 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 203 15 4 203 17 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 16 5 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 203 16 5 203 17 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 17 6 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 203 17 6 203 17 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 27 4 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 203 27 4 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 6 -16 202 8 minecraft:deepslate
execute if score #zs room matches 5 run fill -16 203 6 -16 203 8 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 8 -10 202 8 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 203 8 -10 203 8 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 5 -10 202 5 minecraft:stone
execute if score #zs room matches 5 run fill -16 203 5 -10 203 5 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 6 -10 202 7 minecraft:stone
execute if score #zs room matches 5 run fill -15 203 6 -10 203 7 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 8 -13 202 8 minecraft:stone
execute if score #zs room matches 5 run fill -15 203 8 -13 203 8 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 27 3 202 27 minecraft:stone
execute if score #zs room matches 5 run fill 3 203 27 3 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 27 5 202 27 minecraft:stone
execute if score #zs room matches 5 run fill 5 203 27 5 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 28 5 203 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 204 28 5 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 30 8 203 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 204 30 8 204 33 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 28 9 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 6 204 28 9 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 30 5 203 33 minecraft:stone
execute if score #zs room matches 5 run fill 3 204 30 5 204 33 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 30 9 203 33 minecraft:stone
execute if score #zs room matches 5 run fill 9 204 30 9 204 33 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 38 18 206 38 minecraft:stone
execute if score #zs room matches 5 run fill 16 207 38 18 207 38 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 8 2 207 8 minecraft:deepslate
execute if score #zs room matches 5 run fill 2 208 8 2 208 8 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 36 12 207 36 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 208 36 12 208 36 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 7 -19 207 11 minecraft:stone
execute if score #zs room matches 5 run fill -19 208 7 -19 208 11 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 7 3 207 9 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 7 3 208 9 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 8 4 207 8 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 8 4 208 8 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 34 12 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 34 12 208 35 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 35 11 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 35 11 208 35 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 35 13 207 35 minecraft:stone
execute if score #zs room matches 5 run fill 13 208 35 13 208 35 minecraft:tuff
execute if score #zs room matches 5 positioned 14 201 27 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned -5 201 7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -16 201 1 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 5 205 33 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -10 203 11 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 3 204 14 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned 3 205 30 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -13 201 13 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 5 positioned 4 202 20 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 4 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 5 205 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 8 205 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 5 205 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -3 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -10 202 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -15 201 18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -7 201 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 10 201 23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 1 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -17 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 18 203 25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 4 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 13 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 5 203 38 minecraft:wall_torch[facing=north]
return 6
