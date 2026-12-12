# 구역 건설 (levelup1_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -39 200 -14 -38 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -39 200 -34 -37 200 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 200 -38 -14 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -34 200 -30 -31 200 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill -35 200 -27 -31 200 -25 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 204 -39 -40 205 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -40 208 -30 -40 209 -28 minecraft:andesite
execute if score #zs room matches 4 run fill -40 207 -28 -40 210 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 210 -40 -27 210 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill -38 201 -40 -35 201 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -31 201 -40 -29 202 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -23 208 -40 -23 209 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill -40 201 -11 -40 204 -11 minecraft:andesite
execute if score #zs room matches 4 run fill -40 205 -15 -40 207 -11 minecraft:andesite
execute if score #zs room matches 4 run fill -40 201 -16 -40 202 -14 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 203 -9 -21 205 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 209 -8 -21 210 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -21 207 -7 -21 208 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 203 -1 -40 205 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -28 210 -1 -24 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -26 208 -1 -26 210 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 201 -28 -1 203 -24 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 209 -23 -1 210 -22 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 205 -26 -1 205 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -1 205 -37 -1 205 -33 minecraft:andesite
execute if score #zs room matches 4 run fill -18 202 -40 -14 204 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -10 208 -40 -6 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -12 203 -40 -8 206 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -13 202 -21 -12 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -37 201 -39 -36 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -39 -22 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -38 -21 201 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 -37 -26 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -37 -22 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -36 -35 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -36 -29 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -35 -30 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -35 -24 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -34 -14 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -33 -22 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -33 -17 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -33 -10 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -32 -18 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -32 -9 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -31 -19 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -31 -15 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -31 -9 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -28 -16 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -28 -14 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -28 -10 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -27 -11 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -26 -22 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -26 -16 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -26 -14 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -25 -25 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -25 -20 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -24 -27 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -24 -24 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -24 -22 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -24 -19 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -23 -28 201 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -23 -26 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -23 -20 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -21 -29 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -19 -27 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -17 -26 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -16 -24 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -16 -22 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -15 -23 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -14 -24 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -13 -34 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -11 -22 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -10 -25 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -9 -26 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -8 -27 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -3 -26 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -2 -25 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -39 -29 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -39 -29 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -36 -30 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 -36 -30 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -32 -11 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -13 202 -32 -11 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -31 -14 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 -31 -14 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -31 -10 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 -31 -10 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 202 -24 -23 202 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -23 -24 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -23 -24 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -23 -21 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -23 -21 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -22 -26 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -26 202 -22 -26 202 -18 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -22 -20 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -20 202 -22 -20 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -20 -27 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -27 202 -20 -27 202 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -20 -22 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -20 -22 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -10 -22 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 202 -10 -22 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -9 -23 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -9 -23 202 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -6 -26 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -26 202 -6 -26 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -5 -25 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -5 -25 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -3 -23 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 202 -3 -23 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -2 -22 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -2 -22 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -9 -22 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 203 -9 -22 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -8 -23 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 203 -8 -23 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -6 -25 202 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 203 -6 -25 203 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -3 -22 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 203 -3 -22 203 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -16 -32 202 -15 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 203 -16 -32 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -18 -32 202 -17 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 -18 -32 203 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -16 -34 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 -16 -34 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -6 -31 206 -6 minecraft:deepslate
execute if score #zs room matches 5 run fill -32 207 -6 -31 207 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -8 -30 206 -7 minecraft:stone
execute if score #zs room matches 5 run fill -31 207 -8 -30 207 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -7 -32 206 -7 minecraft:stone
execute if score #zs room matches 5 run fill -32 207 -7 -32 207 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -36 -25 207 -36 minecraft:deepslate
execute if score #zs room matches 5 run fill -25 208 -36 -25 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -28 -15 207 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill -15 208 -28 -15 208 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -27 -14 207 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill -14 208 -27 -14 208 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -39 -11 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -39 -11 208 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -37 -24 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -25 208 -37 -24 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -36 -24 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -24 208 -36 -24 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -27 -16 207 -27 minecraft:stone
execute if score #zs room matches 5 run fill -16 208 -27 -16 208 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -26 -15 207 -26 minecraft:stone
execute if score #zs room matches 5 run fill -15 208 -26 -15 208 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -7 -22 207 -4 minecraft:stone
execute if score #zs room matches 5 run fill -24 208 -7 -22 208 -4 minecraft:tuff
execute if score #zs room matches 5 positioned -13 201 -24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -5 201 -23 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -34 201 -4 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned -19 201 -39 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -21 202 -24 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -18 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -33 203 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -21 201 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -14 201 -22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -35 201 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -26 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -23 202 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -19 202 -31 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -23 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -34 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -39 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -36 204 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -22 205 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -14 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -39 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -39 203 -32 minecraft:wall_torch[facing=east]
return 6
