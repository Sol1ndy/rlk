# 구역 건설 (normal21_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 16 200 -37 17 200 -35 minecraft:deepslate
execute if score #zs room matches 3 run fill -17 200 -31 -16 200 -30 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 200 -37 15 200 -36 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 200 -35 14 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -13 200 -30 -9 200 -27 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 204 -34 -20 205 -33 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 204 -29 -20 204 -26 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 201 -28 -20 203 -23 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 -40 -7 202 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill -12 205 -40 -9 207 -40 minecraft:deepslate
execute if score #zs room matches 3 run fill -2 207 -40 -2 207 -40 minecraft:tuff
execute if score #zs room matches 3 run fill -4 209 -40 -2 210 -40 minecraft:coal_ore
execute if score #zs room matches 3 run fill -15 205 -40 -11 205 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -8 206 -21 -7 206 -21 minecraft:iron_ore
execute if score #zs room matches 3 run fill -17 201 -21 -17 202 -21 minecraft:copper_ore
execute if score #zs room matches 3 run fill -12 206 -21 -7 208 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill -11 202 -21 -8 205 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill -10 204 -21 -5 206 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 209 -38 19 209 -37 minecraft:tuff
execute if score #zs room matches 3 run fill 19 207 -26 19 207 -23 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 205 -39 19 206 -34 minecraft:tuff
execute if score #zs room matches 3 run fill 19 208 -31 19 208 -29 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 201 -21 19 202 -21 minecraft:iron_ore
execute if score #zs room matches 3 run fill 10 205 -40 11 205 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 8 205 -21 8 207 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill 3 205 -21 3 207 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 12 201 -21 13 202 -21 minecraft:cobblestone
execute if score #zs room matches 3 run fill 15 207 -21 19 209 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 204 -21 11 205 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 204 -21 14 205 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 3 run fill 5 201 -33 7 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -32 8 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -32 10 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -31 9 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 -31 11 201 -27 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 -30 -5 201 -30 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 -29 -5 201 -22 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 -25 -1 201 -24 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 -23 -3 201 -22 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -34 9 207 -32 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 208 -34 9 208 -32 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -33 10 207 -33 minecraft:deepslate
execute if score #zs room matches 3 run fill 10 208 -33 10 208 -33 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -22 1 207 -22 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 208 -22 1 208 -22 minecraft:tuff
execute if score #zs room matches 3 run fill -11 201 -34 -10 207 -33 minecraft:stone
execute if score #zs room matches 3 run fill -11 208 -34 -10 208 -33 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -33 8 207 -33 minecraft:stone
execute if score #zs room matches 3 run fill 8 208 -33 8 208 -33 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 -23 1 207 -23 minecraft:stone
execute if score #zs room matches 3 run fill -2 208 -23 1 208 -23 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 -22 -1 207 -22 minecraft:stone
execute if score #zs room matches 3 run fill -2 208 -22 -1 208 -22 minecraft:tuff
execute if score #zs room matches 3 run fill -13 186 -28 -8 199 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 186 -27 -12 199 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 186 -27 -9 186 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 187 -27 -9 188 -22 minecraft:lava
execute if score #zs room matches 5 run fill -12 189 -27 -9 201 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 186 -26 -13 186 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -19 187 -26 -13 188 -22 minecraft:lava
execute if score #zs room matches 5 run fill -19 189 -26 -13 201 -22 minecraft:air
execute if score #zs room matches 5 positioned 5 202 -31 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -17 201 -28 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -2 201 -37 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 13 201 -27 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned 10 202 -30 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned -15 201 -37 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -4 201 -35 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 14 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -4 201 -30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 9 202 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -13 201 -38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -12 201 -37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 2 201 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -16 201 -38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock -7 204 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -19 203 -36 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 18 203 -37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -2 204 -39 minecraft:wall_torch[facing=south]
return 6
