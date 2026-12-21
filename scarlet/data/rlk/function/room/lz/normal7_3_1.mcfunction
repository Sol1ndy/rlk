# 구역 건설 (normal7_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 5 200 -36 9 200 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 29 200 -17 32 200 -16 minecraft:gravel
execute if score #zs room matches 4 run fill 25 200 -10 26 200 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 201 -28 0 202 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -36 0 210 -31 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 -27 0 202 -24 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 201 -40 19 201 -37 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 201 -27 19 202 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 19 202 -24 19 202 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -33 19 202 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -40 14 201 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 7 204 -40 9 204 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 12 201 -40 17 202 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 -20 0 202 -19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 -19 0 209 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 0 206 -19 0 209 -16 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 201 -15 0 202 -11 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 201 -1 3 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 11 203 -1 11 204 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 9 208 -1 13 208 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 39 207 -16 39 208 -13 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 201 -6 39 202 -3 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 201 -5 39 203 -4 minecraft:andesite
execute if score #zs room matches 4 run fill 31 206 -20 36 206 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 20 210 -20 24 210 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 39 202 -20 39 203 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 24 203 -20 25 205 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 26 203 -1 29 204 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 28 201 -1 31 201 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 25 208 -1 26 209 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 37 205 -1 39 208 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 16 201 -34 18 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -33 15 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -20 7 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -19 2 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -19 8 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -18 9 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -17 4 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -17 7 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -17 10 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -15 6 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -15 17 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -14 5 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -14 19 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -13 15 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -13 19 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -12 1 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -12 19 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -9 21 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -7 19 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -7 24 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -6 16 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -6 26 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -5 18 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -4 27 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -13 16 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 -13 16 202 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -12 18 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 -12 18 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -9 19 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 19 202 -9 19 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -5 24 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 20 202 -5 24 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -4 19 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 19 202 -4 19 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -4 25 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 -4 25 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -14 1 206 -13 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 207 -14 1 207 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 -3 36 206 -2 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 207 -3 36 207 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -18 1 206 -15 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 -18 1 207 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -17 6 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 5 207 -17 6 207 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 10 186 -28 19 199 -20 minecraft:deepslate
execute if score #zs room matches 6 run fill 11 186 -27 18 186 -21 minecraft:deepslate
execute if score #zs room matches 6 run fill 11 187 -27 18 188 -21 minecraft:lava
execute if score #zs room matches 6 run fill 11 189 -27 18 201 -21 minecraft:air
execute if score #zs room matches 6 positioned 27 201 -11 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 1 201 -4 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 1 201 -22 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 21 203 -4 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 6 201 -30 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 38 201 -5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 19 202 -11 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 33 201 -10 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned 19 203 -2 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned 27 201 -11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 3 201 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 22 203 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 14 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 31 201 -13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 20 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 31 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 38 203 -14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 18 204 -33 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 38 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 19 203 -20 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 15 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 25 203 -19 minecraft:wall_torch[facing=south]
return 7
