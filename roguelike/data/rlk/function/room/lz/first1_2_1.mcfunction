# 구역 건설 (first1_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 22 200 -27 26 200 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 200 -24 16 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 8 200 -29 10 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill -7 200 -28 -6 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -7 200 -31 -4 200 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 200 -30 -8 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill 23 200 -24 27 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -6 200 -26 -5 200 -25 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 205 -39 -20 206 -37 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 209 -40 -20 210 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 207 -31 -20 209 -28 minecraft:andesite
execute if score #zs room matches 4 run fill -20 202 -23 -20 204 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 -32 -20 210 -28 minecraft:andesite
execute if score #zs room matches 4 run fill -20 203 -40 -20 203 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 203 -40 -7 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -13 202 -40 -9 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -17 204 -40 -17 205 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -6 201 -40 -6 202 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -6 204 -40 -4 205 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -14 206 -21 -11 209 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -8 202 -21 -4 205 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 201 -21 -6 203 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -7 207 -21 -5 207 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -6 203 -21 -2 204 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 5 207 -40 5 207 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 17 210 -40 19 210 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 9 203 -40 14 205 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 5 209 -40 8 210 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 6 202 -40 6 205 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 209 -21 19 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 13 205 -21 17 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 4 203 -21 9 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 2 208 -21 5 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 39 203 -30 39 206 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 204 -27 39 207 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 204 -33 39 204 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 204 -36 39 206 -35 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 39 202 -32 39 205 -30 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 206 -40 39 206 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 201 -40 20 201 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 35 208 -40 38 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 23 204 -40 26 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 21 204 -40 25 204 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 33 202 -40 34 202 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 208 -40 31 210 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 36 206 -21 38 208 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 205 -21 33 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 33 201 -21 38 204 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 201 -36 -19 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -35 -17 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -34 -17 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -33 -16 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -32 -15 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -32 5 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -32 20 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -32 38 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -31 1 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -31 15 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -31 20 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -30 17 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -29 -13 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -29 5 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -27 3 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -27 16 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -34 -18 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -34 -18 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -33 -17 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -32 -16 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 -32 -16 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -31 17 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 -31 17 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -30 16 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 -30 16 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -22 -18 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -22 -18 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -27 -18 202 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 203 -27 -18 203 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -28 3 207 -28 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 208 -28 3 208 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -29 3 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill 2 208 -29 3 208 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -28 2 207 -28 minecraft:stone
execute if score #zs room matches 5 run fill 2 208 -28 2 208 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 22 186 -32 28 199 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 186 -29 23 199 -23 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 186 -29 39 199 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 22 186 -28 25 199 -25 minecraft:deepslate
execute if score #zs room matches 7 run fill 26 186 -28 28 199 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 22 186 -26 24 199 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 23 186 -31 27 186 -28 minecraft:deepslate
execute if score #zs room matches 7 run fill 23 187 -31 27 188 -28 minecraft:lava
execute if score #zs room matches 7 run fill 23 189 -31 27 201 -28 minecraft:air
execute if score #zs room matches 7 run fill 20 186 -28 22 186 -24 minecraft:deepslate
execute if score #zs room matches 7 run fill 20 187 -28 22 188 -24 minecraft:lava
execute if score #zs room matches 7 run fill 20 189 -28 22 201 -24 minecraft:air
execute if score #zs room matches 7 run fill 28 186 -28 38 186 -24 minecraft:deepslate
execute if score #zs room matches 7 run fill 28 187 -28 38 188 -24 minecraft:lava
execute if score #zs room matches 7 run fill 28 189 -28 38 201 -24 minecraft:air
execute if score #zs room matches 7 run fill 23 186 -27 24 186 -26 minecraft:deepslate
execute if score #zs room matches 7 run fill 23 187 -27 24 188 -26 minecraft:lava
execute if score #zs room matches 7 run fill 23 189 -27 24 201 -26 minecraft:air
execute if score #zs room matches 7 run fill 27 186 -27 27 186 -24 minecraft:deepslate
execute if score #zs room matches 7 run fill 27 187 -27 27 188 -24 minecraft:lava
execute if score #zs room matches 7 run fill 27 189 -27 27 201 -24 minecraft:air
execute if score #zs room matches 7 run fill 23 186 -25 23 186 -24 minecraft:deepslate
execute if score #zs room matches 7 run fill 23 187 -25 23 188 -24 minecraft:lava
execute if score #zs room matches 8 run fill 23 189 -25 23 201 -24 minecraft:air
execute if score #zs room matches 8 positioned 22 201 -33 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned -2 201 -27 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned 5 201 -34 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -15 201 -28 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned -2 201 -23 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned -14 201 -34 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 8 positioned 26 201 -32 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 8 positioned 19 201 -34 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -3 201 -30 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -10 201 -26 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned 2 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 3 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 12 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -3 201 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 31 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -16 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 4 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 17 202 -27 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 run setblock 17 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 38 203 -23 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 38 204 -37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 31 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 17 205 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -19 204 -35 minecraft:wall_torch[facing=east]
return 9
