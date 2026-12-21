# 구역 건설 (normal17_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 15 200 35 16 200 36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 28 13 200 30 minecraft:gravel
execute if score #zs room matches 4 run fill 15 200 29 16 200 30 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 200 32 15 200 34 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 204 2 0 205 3 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 202 8 0 202 13 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 201 3 0 202 7 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 4 0 210 6 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 205 3 0 207 3 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 206 11 0 206 13 minecraft:tuff
execute if score #zs room matches 4 run fill 19 206 2 19 206 5 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 206 13 19 208 16 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 202 14 19 205 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 208 13 19 208 16 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 207 11 19 210 16 minecraft:iron_ore
execute if score #zs room matches 4 run fill 1 210 0 6 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill 18 208 0 19 210 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 3 206 0 4 208 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 1 203 0 3 206 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 23 0 210 24 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 204 32 0 206 36 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 25 0 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill 0 204 25 0 204 29 minecraft:andesite
execute if score #zs room matches 4 run fill 0 207 34 0 207 39 minecraft:tuff
execute if score #zs room matches 4 run fill 0 209 23 0 210 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 28 19 206 30 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 31 19 204 33 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 207 23 19 210 28 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 201 39 19 202 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 204 41 0 207 42 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 43 0 209 44 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 202 43 0 203 44 minecraft:andesite
execute if score #zs room matches 4 run fill 19 204 46 19 204 46 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 203 45 19 203 45 minecraft:tuff
execute if score #zs room matches 4 run fill 19 206 54 19 206 55 minecraft:andesite
execute if score #zs room matches 4 run fill 4 210 59 7 210 59 minecraft:andesite
execute if score #zs room matches 4 run fill 17 207 59 17 209 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 12 208 59 17 210 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 9 210 59 10 210 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 204 59 0 206 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 59 0 210 59 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 6 201 10 9 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 12 6 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 12 9 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 16 5 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 22 11 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 23 10 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 24 1 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 24 9 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 25 3 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 25 8 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 26 5 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 34 5 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 35 12 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 36 4 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 36 13 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 37 1 201 45 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 37 10 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 37 14 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 38 3 201 42 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 38 9 201 46 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 43 2 201 46 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 44 5 201 47 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 45 4 201 46 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 45 8 201 47 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 47 4 201 47 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 12 8 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 12 8 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 16 6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 16 6 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 17 5 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 17 5 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 18 2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 18 2 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 18 8 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 18 8 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 19 1 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 19 1 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 22 2 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 22 2 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 22 9 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 22 9 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 23 3 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 23 3 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 23 7 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 23 7 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 24 6 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 24 6 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 25 5 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 25 5 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 36 10 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 36 10 202 36 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 37 9 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 37 9 202 37 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 38 8 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 38 8 202 42 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 43 8 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 43 8 202 43 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 44 8 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 44 8 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 17 6 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 203 17 6 203 23 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 18 5 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 203 18 5 203 22 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 18 7 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 203 18 7 203 22 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 19 2 202 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 203 19 2 203 21 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 23 5 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 203 23 5 203 23 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 23 12 205 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 206 23 12 206 24 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 23 11 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 11 206 23 11 206 24 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 27 18 206 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 18 207 27 18 207 27 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 32 18 206 32 minecraft:deepslate
execute if score #zs room matches 5 run fill 18 207 32 18 207 32 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 28 18 206 31 minecraft:stone
execute if score #zs room matches 5 run fill 18 207 28 18 207 31 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 34 4 207 35 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 208 34 4 208 35 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 43 4 207 44 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 208 43 4 208 44 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 50 5 207 50 minecraft:deepslate
execute if score #zs room matches 5 run fill 4 208 50 5 208 50 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 49 5 207 49 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 49 5 208 49 minecraft:tuff
execute if score #zs room matches 5 run fill 11 186 0 17 199 12 minecraft:deepslate
execute if score #zs room matches 6 run fill 11 186 14 17 199 20 minecraft:deepslate
execute if score #zs room matches 7 run fill 11 186 39 15 199 50 minecraft:deepslate
execute if score #zs room matches 7 run fill 11 186 52 15 199 59 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 186 1 16 186 11 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 1 16 188 11 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 1 16 201 11 minecraft:air
execute if score #zs room matches 8 run fill 12 186 15 16 186 19 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 15 16 188 19 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 9 run fill 12 186 40 14 186 49 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 40 14 188 49 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 40 14 201 49 minecraft:air
execute if score #zs room matches 9 run fill 12 186 53 14 186 58 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 53 14 188 58 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 53 14 201 58 minecraft:air
execute if score #zs room matches 9 positioned 4 201 27 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 18 201 35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 15 201 58 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned 11 201 50 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 9 positioned 1 201 46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 15 201 50 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned 6 201 54 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 11 201 19 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 15 201 42 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 17 201 52 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 12 201 45 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 15 201 41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 13 201 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 10 202 35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 8 203 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 2 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 15 201 20 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 12 201 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 6 201 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 run setblock 1 203 31 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 1 203 30 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 6 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 1 204 40 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 1 203 26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 1 205 22 minecraft:wall_torch[facing=east]
return 10
