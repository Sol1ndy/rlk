# 구역 건설 (first8_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 0 -2 208 19 minecraft:air
execute if score #zs room matches 3 run fill -20 209 0 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 -17 -11 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -7 200 7 -5 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -39 200 6 -37 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -18 200 -18 -17 200 -15 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 -2 -9 200 1 minecraft:deepslate
execute if score #zs room matches 5 run fill -40 204 14 -40 204 18 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 210 11 -40 210 13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 210 13 -40 210 17 minecraft:tuff
execute if score #zs room matches 5 run fill -40 206 6 -40 209 10 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 210 0 -27 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 0 -39 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -34 210 0 -30 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill -38 201 0 -35 203 0 minecraft:deepslate
execute if score #zs room matches 5 run fill -26 201 19 -21 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill -40 207 19 -39 209 19 minecraft:coal_ore
execute if score #zs room matches 5 run fill -27 201 19 -24 202 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -33 204 19 -31 205 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill -30 203 19 -30 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill -34 203 19 -29 203 19 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 206 -13 -20 207 -10 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 207 -6 -20 207 -5 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 208 -20 -20 208 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -20 210 -16 -20 210 -12 minecraft:copper_ore
execute if score #zs room matches 5 run fill -1 209 -19 -1 210 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 201 -12 -1 201 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -1 203 -7 -1 203 -7 minecraft:iron_ore
execute if score #zs room matches 5 run fill -6 204 -20 -6 204 -20 minecraft:iron_ore
execute if score #zs room matches 5 run fill -12 210 -20 -11 210 -20 minecraft:andesite
execute if score #zs room matches 5 run fill -20 203 -20 -15 203 -20 minecraft:andesite
execute if score #zs room matches 5 run fill -6 208 -20 -4 209 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -1 206 1 -1 206 2 minecraft:tuff
execute if score #zs room matches 5 run fill -1 205 13 -1 205 17 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 204 5 -1 205 8 minecraft:andesite
execute if score #zs room matches 5 run fill -1 206 5 -1 207 10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -1 208 15 -1 208 17 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 205 2 -1 206 2 minecraft:tuff
execute if score #zs room matches 5 run fill -20 208 31 -20 208 35 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 201 28 -20 203 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 202 23 -20 205 28 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 205 38 -20 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 22 -1 210 23 minecraft:copper_ore
execute if score #zs room matches 5 run fill -1 203 25 -1 204 29 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 205 39 -1 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill -1 207 24 -1 207 27 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -10 203 39 -5 204 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 205 39 -19 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill -15 201 39 -14 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -9 203 39 -6 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -17 204 39 -13 206 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 5 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 0 -2 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 5 run fill -4 201 -19 -4 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 -15 -2 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -14 -5 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 0 -17 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 3 -29 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 6 -31 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 7 -34 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 7 -29 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 9 -36 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 9 -28 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 10 -25 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 11 -23 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 11 -2 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 12 -25 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 12 -22 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 13 -30 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 14 -23 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 14 -21 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 14 -3 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 15 -32 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 16 -10 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 17 -9 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 18 -31 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 18 -10 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 19 -2 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 20 -11 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 21 -14 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 21 -10 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 22 -16 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 24 -17 201 26 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 27 -8 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 29 -17 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 29 -9 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 30 -16 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 31 -15 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 33 -6 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 35 -17 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -19 -2 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -3 202 -19 -2 202 -16 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -1 -18 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -1 -18 202 -1 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 4 -28 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -28 202 4 -28 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 12 -26 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -28 202 12 -26 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 13 -29 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -29 202 13 -29 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 13 -25 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -25 202 13 -25 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 14 -30 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -30 202 14 -30 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 14 -24 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -24 202 14 -24 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 14 -2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -2 202 14 -2 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 15 -31 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -31 202 15 -31 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 15 -23 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 202 15 -23 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 15 -3 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 15 -3 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 16 -6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 16 -6 202 16 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 17 -6 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 202 17 -6 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 18 -28 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -28 202 18 -28 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 34 -7 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 34 -7 202 34 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 5 -28 201 5 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 202 5 -28 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -1 -17 201 -1 minecraft:stone
execute if score #zs room matches 6 run fill -17 202 -1 -17 202 -1 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 3 -28 201 3 minecraft:stone
execute if score #zs room matches 6 run fill -28 202 3 -28 202 3 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 33 -7 201 33 minecraft:stone
execute if score #zs room matches 6 run fill -7 202 33 -7 202 33 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 35 -7 201 35 minecraft:stone
execute if score #zs room matches 6 run fill -7 202 35 -7 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -7 -16 202 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -19 203 -7 -16 203 -5 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -6 -15 202 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -15 203 -6 -15 203 -5 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 2 -25 202 3 minecraft:deepslate
execute if score #zs room matches 6 run fill -27 203 2 -25 203 3 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 6 -23 202 6 minecraft:deepslate
execute if score #zs room matches 6 run fill -24 203 6 -23 203 6 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 32 -10 202 33 minecraft:deepslate
execute if score #zs room matches 6 run fill -12 203 32 -10 203 33 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -7 -15 202 -7 minecraft:stone
execute if score #zs room matches 6 run fill -15 203 -7 -15 203 -7 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -4 -15 202 -2 minecraft:stone
execute if score #zs room matches 6 run fill -19 203 -4 -15 203 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 1 -23 202 1 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 1 -23 203 1 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 2 -23 202 5 minecraft:stone
execute if score #zs room matches 6 run fill -24 203 2 -23 203 5 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 4 -25 202 6 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 4 -25 203 6 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 32 -8 202 35 minecraft:stone
execute if score #zs room matches 6 run fill -9 203 32 -8 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 34 -10 202 35 minecraft:stone
execute if score #zs room matches 6 run fill -12 203 34 -10 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 3 -10 205 3 minecraft:deepslate
execute if score #zs room matches 6 run fill -11 206 3 -10 206 3 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 4 -10 205 4 minecraft:stone
execute if score #zs room matches 6 run fill -11 206 4 -10 206 4 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -6 -2 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -2 207 -6 -2 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 29 -6 206 30 minecraft:deepslate
execute if score #zs room matches 6 run fill -6 207 29 -6 207 30 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -10 -5 206 -9 minecraft:stone
execute if score #zs room matches 6 run fill -6 207 -10 -5 207 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -4 -2 206 -3 minecraft:stone
execute if score #zs room matches 6 run fill -2 207 -4 -2 207 -3 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 29 -7 206 30 minecraft:stone
execute if score #zs room matches 6 run fill -7 207 29 -7 207 30 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -13 -10 207 -13 minecraft:deepslate
execute if score #zs room matches 6 run fill -11 208 -13 -10 208 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 30 -18 207 31 minecraft:deepslate
execute if score #zs room matches 6 run fill -18 208 30 -18 208 31 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -12 -10 207 -12 minecraft:stone
execute if score #zs room matches 6 run fill -12 208 -12 -10 208 -12 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -11 -11 207 -11 minecraft:stone
execute if score #zs room matches 6 run fill -12 208 -11 -11 208 -11 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 4 -16 207 5 minecraft:stone
execute if score #zs room matches 6 run fill -17 208 4 -16 208 5 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 18 -23 207 18 minecraft:stone
execute if score #zs room matches 6 run fill -27 208 18 -23 208 18 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 30 -19 207 35 minecraft:stone
execute if score #zs room matches 6 run fill -19 208 30 -19 208 35 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 32 -18 207 35 minecraft:stone
execute if score #zs room matches 6 run fill -18 208 32 -18 208 35 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 33 -16 207 34 minecraft:stone
execute if score #zs room matches 6 run fill -17 208 33 -16 208 34 minecraft:tuff
execute if score #zs room matches 6 positioned -5 201 25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -15 202 29 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -12 202 25 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -19 201 21 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -31 202 9 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -16 201 -13 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -26 201 7 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -23 202 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -25 202 11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -9 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -16 201 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -12 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -19 201 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -19 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -5 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -18 201 -9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -4 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -15 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock -2 205 -16 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -8 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -19 205 -1 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -19 203 -10 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -19 203 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -2 205 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -2 203 28 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -22 203 1 minecraft:wall_torch[facing=south]
return 7
