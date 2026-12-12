# 구역 건설 (levelup0_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 24 200 34 27 200 37 minecraft:cobblestone
execute if score #zs room matches 3 run fill 20 204 37 20 205 38 minecraft:coal_ore
execute if score #zs room matches 3 run fill 20 207 35 20 208 37 minecraft:cobblestone
execute if score #zs room matches 3 run fill 37 201 20 39 203 20 minecraft:andesite
execute if score #zs room matches 3 run fill 28 202 20 31 203 20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 20 206 20 23 208 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 27 209 20 32 210 20 minecraft:andesite
execute if score #zs room matches 3 run fill 27 208 20 32 210 20 minecraft:tuff
execute if score #zs room matches 3 run fill 23 204 39 24 207 39 minecraft:coal_ore
execute if score #zs room matches 3 run fill 21 206 39 25 207 39 minecraft:coal_ore
execute if score #zs room matches 3 run fill 34 204 39 35 205 39 minecraft:tuff
execute if score #zs room matches 3 run fill 35 205 39 38 208 39 minecraft:coal_ore
execute if score #zs room matches 3 run fill 27 208 39 29 209 39 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 208 31 59 210 36 minecraft:iron_ore
execute if score #zs room matches 3 run fill 59 209 24 59 210 28 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 203 26 59 206 28 minecraft:iron_ore
execute if score #zs room matches 3 run fill 55 203 20 56 203 20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 50 203 20 53 206 20 minecraft:tuff
execute if score #zs room matches 3 run fill 42 210 39 47 210 39 minecraft:deepslate
execute if score #zs room matches 3 run fill 40 201 39 42 201 39 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 44 206 39 47 208 39 minecraft:andesite
execute if score #zs room matches 3 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 34 201 25 34 201 27 minecraft:tuff
execute if score #zs room matches 3 run fill 35 201 26 35 201 32 minecraft:tuff
execute if score #zs room matches 3 run fill 57 201 27 58 201 37 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 28 33 201 28 minecraft:tuff
execute if score #zs room matches 3 run fill 26 201 29 26 201 30 minecraft:tuff
execute if score #zs room matches 3 run fill 27 201 30 34 201 30 minecraft:tuff
execute if score #zs room matches 3 run fill 56 201 33 56 201 37 minecraft:tuff
execute if score #zs room matches 3 run fill 34 201 28 34 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 34 202 28 34 202 29 minecraft:tuff
execute if score #zs room matches 3 run fill 27 201 29 33 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 27 202 29 33 202 29 minecraft:tuff
execute if score #zs room matches 3 run fill 38 201 38 42 207 38 minecraft:stone
execute if score #zs room matches 3 run fill 38 208 38 42 208 38 minecraft:tuff
execute if score #zs room matches 3 run fill 47 186 26 55 199 31 minecraft:deepslate
execute if score #zs room matches 4 run fill 26 186 32 33 199 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 186 27 54 186 30 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 187 27 54 188 30 minecraft:lava
execute if score #zs room matches 5 run fill 48 189 27 54 201 30 minecraft:air
execute if score #zs room matches 5 run fill 27 186 33 32 186 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 187 33 32 188 38 minecraft:lava
execute if score #zs room matches 5 run fill 27 189 33 32 201 38 minecraft:air
execute if score #zs room matches 5 positioned 46 201 26 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 27 201 21 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 28 201 24 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 5 positioned 30 201 32 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 34 201 24 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 54 201 35 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 44 201 35 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 38 201 21 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 56 201 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 42 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 50 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 30 201 31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 44 201 22 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 58 203 26 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 21 203 23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 44 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 21 203 25 minecraft:wall_torch[facing=east]
return 6
