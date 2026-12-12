# 구역 건설 (levelup5_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -16 200 -12 -12 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -19 200 6 -16 200 8 minecraft:deepslate
execute if score #zs room matches 3 run fill -17 200 5 -15 200 7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -17 200 -10 -15 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 206 -3 -20 207 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 -9 -20 204 -7 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -20 204 -6 -20 205 -6 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 210 -19 -20 210 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 209 -7 -1 209 -7 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 206 -16 -1 206 -11 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -1 206 -19 -1 208 -14 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 207 -10 -1 209 -7 minecraft:deepslate
execute if score #zs room matches 3 run fill -17 208 -20 -12 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 204 -20 -2 207 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -5 201 -20 -4 204 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 210 5 -20 210 10 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 205 0 -20 206 4 minecraft:tuff
execute if score #zs room matches 3 run fill -20 205 1 -20 207 5 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 209 4 -1 210 6 minecraft:coal_ore
execute if score #zs room matches 3 run fill -1 206 17 -1 208 17 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 206 6 -1 206 9 minecraft:andesite
execute if score #zs room matches 3 run fill -1 202 4 -1 204 5 minecraft:iron_ore
execute if score #zs room matches 3 run fill -3 202 19 -2 202 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -10 202 19 -6 202 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill -6 205 19 -1 207 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -15 210 19 -10 210 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -6 210 19 -4 210 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -4 203 19 -3 205 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 3 run fill -7 201 -19 -2 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 -18 -7 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 -15 -8 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 -14 -6 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 -13 -2 201 -13 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 -12 -3 201 -12 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 0 -2 201 0 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 1 -5 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 1 -2 201 1 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 5 -6 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 6 -6 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 9 -2 201 17 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 10 -3 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 14 -3 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 -18 -2 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -6 202 -18 -2 202 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 -14 -2 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -5 202 -14 -2 202 -14 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 1 -3 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 202 1 -3 202 2 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 2 -2 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -2 202 2 -2 202 2 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 3 -4 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 202 3 -4 202 4 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 5 -5 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -5 202 5 -5 202 9 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 8 -2 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 202 8 -2 202 8 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 9 -3 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 202 9 -3 202 9 minecraft:tuff
execute if score #zs room matches 3 run fill -3 201 3 -2 202 7 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -3 203 3 -2 203 7 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 5 -4 202 7 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -4 203 5 -4 203 7 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -3 -19 205 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 206 -3 -19 206 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 2 -16 205 3 minecraft:stone
execute if score #zs room matches 3 run fill -17 206 2 -16 206 3 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 -17 -8 207 -16 minecraft:stone
execute if score #zs room matches 3 run fill -9 208 -17 -8 208 -16 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 9 -19 207 14 minecraft:stone
execute if score #zs room matches 3 run fill -19 208 9 -19 208 14 minecraft:tuff
execute if score #zs room matches 3 positioned -5 202 2 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 3 positioned -13 201 -6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 3 positioned -15 201 -13 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 3 positioned -7 202 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -4 201 -7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -6 201 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -7 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -14 201 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -7 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -9 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock -18 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -19 203 0 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -19 203 -8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -18 203 -19 minecraft:wall_torch[facing=south]
return 4
