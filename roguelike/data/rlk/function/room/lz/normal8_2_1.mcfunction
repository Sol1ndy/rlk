# 구역 건설 (normal8_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 10 200 -19 11 200 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 200 -18 7 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 -14 8 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -22 13 200 -21 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 11 8 200 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 12 200 9 16 200 10 minecraft:gravel
execute if score #zs room matches 4 run fill 5 200 -3 7 200 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 200 -27 13 200 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 208 -36 0 210 -35 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 209 -31 0 210 -27 minecraft:andesite
execute if score #zs room matches 4 run fill 0 207 -38 0 208 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 205 -22 0 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 -30 0 203 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 208 -29 19 209 -25 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 203 -40 19 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -38 19 201 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 -33 19 204 -30 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 202 -37 19 204 -33 minecraft:andesite
execute if score #zs room matches 4 run fill 8 207 -40 12 209 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 4 202 -40 8 205 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 7 201 -40 10 201 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 202 -17 0 203 -14 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 -6 0 206 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 0 208 -3 0 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -10 19 208 -6 minecraft:andesite
execute if score #zs room matches 4 run fill 19 203 -14 19 204 -11 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 204 -11 19 205 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 210 -10 19 210 -8 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 203 7 0 206 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 205 4 0 207 9 minecraft:tuff
execute if score #zs room matches 4 run fill 0 205 4 0 206 5 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 210 8 0 210 11 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 207 5 19 208 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 3 19 210 4 minecraft:tuff
execute if score #zs room matches 4 run fill 19 206 9 19 208 14 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 0 19 210 1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 206 0 19 208 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 207 16 19 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill 15 208 19 17 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 209 19 8 210 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 10 202 19 14 202 19 minecraft:andesite
execute if score #zs room matches 4 run fill 3 205 19 4 205 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 208 19 8 210 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -39 1 201 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -39 7 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -37 10 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -36 2 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -36 6 201 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -36 11 201 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -35 4 201 -34 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -35 11 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -33 3 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -30 10 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -13 18 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -11 15 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -11 18 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -4 9 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -3 18 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -2 17 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -1 9 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 0 12 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 0 16 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 1 10 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 1 17 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 3 17 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 4 16 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 5 10 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 5 15 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 6 11 201 6 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 7 11 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -39 6 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 -39 6 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -36 5 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 -36 5 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -36 9 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -36 9 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -35 5 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 -35 5 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -35 10 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 -35 10 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -34 10 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -34 10 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -33 4 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 -33 4 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -31 9 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 -31 9 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -11 17 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 -11 17 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -10 18 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 18 202 -10 18 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -5 15 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 15 202 -5 15 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -4 14 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -4 14 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 0 13 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 13 202 0 13 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 1 12 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 1 12 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 1 15 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 1 15 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 2 12 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 2 12 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 3 16 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 3 16 202 3 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 4 11 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 4 11 202 5 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -34 9 202 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 203 -34 9 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -33 7 202 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 203 -33 7 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -17 9 207 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 208 -17 9 208 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 18 14 207 18 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 208 18 14 208 18 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -35 7 207 -34 minecraft:stone
execute if score #zs room matches 5 run fill 6 208 -35 7 208 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -17 8 207 -16 minecraft:stone
execute if score #zs room matches 5 run fill 8 208 -17 8 208 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 2 11 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 2 11 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 3 9 207 4 minecraft:stone
execute if score #zs room matches 5 run fill 9 208 3 9 208 4 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 4 10 207 4 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 4 10 208 4 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 18 11 207 18 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 18 11 208 18 minecraft:tuff
execute if score #zs room matches 5 run fill 0 186 -28 6 199 -22 minecraft:deepslate
execute if score #zs room matches 6 run fill 8 186 -28 12 199 -22 minecraft:deepslate
execute if score #zs room matches 6 run fill 14 186 -28 19 199 -22 minecraft:deepslate
execute if score #zs room matches 6 run fill 5 186 -27 9 199 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 1 186 -27 5 186 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 1 187 -27 5 188 -23 minecraft:lava
execute if score #zs room matches 7 run fill 1 189 -27 5 201 -23 minecraft:air
execute if score #zs room matches 7 run fill 9 186 -27 11 186 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 9 187 -27 11 188 -23 minecraft:lava
execute if score #zs room matches 7 run fill 9 189 -27 11 201 -23 minecraft:air
execute if score #zs room matches 7 run fill 15 186 -27 18 186 -23 minecraft:deepslate
execute if score #zs room matches 7 run fill 15 187 -27 18 188 -23 minecraft:lava
execute if score #zs room matches 7 run fill 15 189 -27 18 201 -23 minecraft:air
execute if score #zs room matches 7 run fill 6 186 -26 8 186 -24 minecraft:deepslate
execute if score #zs room matches 7 run fill 6 187 -26 8 188 -24 minecraft:lava
execute if score #zs room matches 7 run fill 6 189 -26 8 201 -24 minecraft:air
execute if score #zs room matches 7 positioned 15 201 -28 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 15 201 16 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 14 201 -37 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned 11 201 12 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 17 203 -6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned 11 202 6 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 8 201 13 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned 4 201 -3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 5 202 -30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 15 201 11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 3 201 0 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 8 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 2 201 0 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 17 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 2 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 8 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 6 201 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 run setblock 1 203 -13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 18 203 2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 17 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 18 203 13 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 18 204 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 18 204 -1 minecraft:wall_torch[facing=west]
return 8
