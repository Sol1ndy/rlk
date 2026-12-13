# 구역 건설 (normal25_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -19 -22 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 0 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 0 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -38 200 12 -35 200 15 minecraft:gravel
execute if score #zs room matches 3 run fill -35 200 12 -33 200 14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -35 200 11 -34 200 13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -33 200 -14 -30 200 -11 minecraft:gravel
execute if score #zs room matches 3 run fill -32 200 -4 -31 200 -2 minecraft:gravel
execute if score #zs room matches 3 run fill -40 206 -19 -40 206 -16 minecraft:tuff
execute if score #zs room matches 3 run fill -40 205 -12 -40 205 -12 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -9 -40 202 -9 minecraft:tuff
execute if score #zs room matches 3 run fill -40 208 -11 -40 209 -9 minecraft:copper_ore
execute if score #zs room matches 3 run fill -40 203 -7 -40 203 -3 minecraft:andesite
execute if score #zs room matches 3 run fill -40 208 -15 -40 209 -11 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 204 -20 -21 205 -18 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -21 208 -18 -21 208 -17 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 209 -4 -21 210 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -29 205 -20 -24 205 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -34 207 -20 -31 208 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -29 203 -20 -24 204 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -40 202 -20 -35 202 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -40 209 13 -40 210 14 minecraft:coal_ore
execute if score #zs room matches 3 run fill -40 204 5 -40 207 8 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -40 209 5 -40 209 7 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 206 13 -21 207 17 minecraft:tuff
execute if score #zs room matches 3 run fill -21 202 15 -21 203 18 minecraft:coal_ore
execute if score #zs room matches 3 run fill -34 203 19 -33 206 19 minecraft:tuff
execute if score #zs room matches 3 run fill -28 209 19 -28 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 201 19 -35 201 19 minecraft:andesite
execute if score #zs room matches 3 run fill -23 207 19 -21 207 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 205 19 -39 206 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -38 210 19 -38 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -19 -22 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 0 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -39 201 -3 -35 201 -3 minecraft:tuff
execute if score #zs room matches 3 run fill -35 201 -2 -35 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 5 -38 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 5 -30 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 6 -33 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -37 201 7 -36 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -2 -36 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -39 202 -2 -36 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 -1 -36 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -36 202 -1 -36 202 4 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 6 -36 207 6 minecraft:deepslate
execute if score #zs room matches 3 run fill -36 208 6 -36 208 6 minecraft:tuff
execute if score #zs room matches 3 run fill -39 201 -1 -37 207 4 minecraft:stone
execute if score #zs room matches 3 run fill -39 208 -1 -37 208 4 minecraft:tuff
execute if score #zs room matches 3 run fill -37 201 5 -36 207 5 minecraft:stone
execute if score #zs room matches 3 run fill -37 208 5 -36 208 5 minecraft:tuff
execute if score #zs room matches 3 run fill -37 201 6 -37 207 6 minecraft:stone
execute if score #zs room matches 3 run fill -37 208 6 -37 208 6 minecraft:tuff
execute if score #zs room matches 3 run fill -31 186 7 -27 199 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -38 186 9 -33 199 17 minecraft:deepslate
execute if score #zs room matches 4 run fill -30 186 8 -28 186 18 minecraft:deepslate
execute if score #zs room matches 5 run fill -30 187 8 -28 188 18 minecraft:lava
execute if score #zs room matches 5 run fill -30 189 8 -28 201 18 minecraft:air
execute if score #zs room matches 5 run fill -37 186 10 -34 186 16 minecraft:deepslate
execute if score #zs room matches 5 run fill -37 187 10 -34 188 16 minecraft:lava
execute if score #zs room matches 5 run fill -37 189 10 -34 201 16 minecraft:air
execute if score #zs room matches 5 positioned -36 201 -16 run function rlk:room/prop/m_work
execute if score #zs room matches 5 positioned -27 201 11 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 5 positioned -32 202 5 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned -34 201 -10 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -24 201 4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -33 201 14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -31 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -28 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -31 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -34 201 2 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 run setblock -22 203 6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -39 204 7 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 204 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 15 minecraft:wall_torch[facing=east]
return 6
