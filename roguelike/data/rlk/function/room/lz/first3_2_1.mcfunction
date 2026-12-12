# 구역 건설 (first3_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -17 200 25 -13 200 26 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -13 200 31 -10 200 32 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 24 -4 200 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 200 3 10 200 5 minecraft:gravel
execute if score #zs room matches 4 run fill 15 200 11 16 200 14 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 200 16 2 200 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 200 31 10 200 34 minecraft:deepslate
execute if score #zs room matches 4 run fill 8 200 2 11 200 4 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 209 28 -20 209 30 minecraft:andesite
execute if score #zs room matches 4 run fill -20 204 30 -20 206 35 minecraft:andesite
execute if score #zs room matches 4 run fill -20 202 36 -20 204 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 204 20 -15 207 20 minecraft:andesite
execute if score #zs room matches 4 run fill -11 207 20 -6 210 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill -9 205 20 -8 208 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 202 39 -16 202 39 minecraft:andesite
execute if score #zs room matches 4 run fill -17 207 39 -15 210 39 minecraft:tuff
execute if score #zs room matches 4 run fill -6 204 39 -3 204 39 minecraft:tuff
execute if score #zs room matches 4 run fill -19 208 39 -19 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -16 203 39 -14 204 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 202 9 0 202 10 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 1 0 203 1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 7 0 208 11 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 7 0 202 9 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 201 14 0 203 15 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 205 5 19 205 5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 207 3 19 210 3 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 206 9 19 208 9 minecraft:tuff
execute if score #zs room matches 4 run fill 19 202 7 19 203 10 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 203 11 19 206 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 10 19 207 12 minecraft:andesite
execute if score #zs room matches 4 run fill 8 208 0 9 210 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 5 205 0 6 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 18 204 0 18 207 0 minecraft:tuff
execute if score #zs room matches 4 run fill 0 206 0 4 207 0 minecraft:tuff
execute if score #zs room matches 4 run fill 19 209 24 19 210 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 34 19 203 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 203 22 19 205 26 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 203 34 19 204 34 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 206 39 16 209 39 minecraft:andesite
execute if score #zs room matches 4 run fill 1 203 39 2 206 39 minecraft:andesite
execute if score #zs room matches 4 run fill 3 205 39 6 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill 5 206 39 6 208 39 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 15 201 1 15 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 7 16 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 8 14 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 8 18 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 9 11 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 10 17 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 26 17 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 27 18 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 28 15 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 31 5 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 32 -5 201 32 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 32 4 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 33 -4 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 33 18 201 33 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 34 -3 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 34 3 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 34 17 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 35 13 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 37 12 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 38 12 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 1 18 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 1 18 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 7 18 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 7 18 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 28 18 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 28 18 202 32 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 28 -6 206 29 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 207 28 -6 207 29 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 28 -7 206 29 minecraft:stone
execute if score #zs room matches 4 run fill -7 207 28 -7 207 29 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 23 12 207 24 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 208 23 12 208 24 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 38 7 207 38 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 208 38 7 208 38 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 23 11 207 24 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 23 11 208 24 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 38 5 207 38 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 38 5 208 38 minecraft:tuff
execute if score #zs room matches 4 run fill 12 186 12 19 199 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 186 20 -12 199 25 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 186 27 -12 199 33 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 186 34 -10 199 39 minecraft:deepslate
execute if score #zs room matches 6 run fill 13 186 13 18 186 19 minecraft:deepslate
execute if score #zs room matches 7 run fill 13 187 13 18 188 19 minecraft:lava
execute if score #zs room matches 8 run fill 13 189 13 18 201 19 minecraft:air
execute if score #zs room matches 8 run fill -17 186 21 -13 186 24 minecraft:deepslate
execute if score #zs room matches 8 run fill -17 187 21 -13 188 24 minecraft:lava
execute if score #zs room matches 8 run fill -17 189 21 -13 201 24 minecraft:air
execute if score #zs room matches 9 run fill -17 186 28 -13 186 32 minecraft:deepslate
execute if score #zs room matches 9 run fill -17 187 28 -13 188 32 minecraft:lava
execute if score #zs room matches 9 run fill -17 189 28 -13 201 32 minecraft:air
execute if score #zs room matches 9 run fill -19 186 35 -11 186 38 minecraft:deepslate
execute if score #zs room matches 9 run fill -19 187 35 -11 188 38 minecraft:lava
execute if score #zs room matches 9 run fill -19 189 35 -11 201 38 minecraft:air
execute if score #zs room matches 9 positioned 5 201 16 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned -2 201 26 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -1 201 30 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned -11 201 25 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 0 201 36 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned 13 201 20 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 9 positioned 5 201 25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -17 201 27 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 0 201 23 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 8 201 11 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 17 201 23 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 15 201 21 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 5 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 14 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 8 201 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 16 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 14 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 11 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 8 202 37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 7 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 17 203 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 16 203 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 run setblock 10 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -19 203 34 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 18 203 37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -19 203 27 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -10 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 13 203 38 minecraft:wall_torch[facing=north]
return 10
