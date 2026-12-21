# 구역 건설 (levelup3_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -2 200 7 1 200 8 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 210 15 -20 210 16 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 208 10 -20 209 14 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 205 18 -20 206 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -19 204 0 -14 205 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -4 209 0 -1 210 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -8 209 0 -7 210 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -15 205 0 -14 205 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 207 19 -16 209 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -13 210 19 -13 210 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -9 205 19 -5 208 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -18 201 19 -17 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 2 19 205 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 15 19 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 208 14 19 208 14 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 12 19 209 13 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 206 5 19 206 10 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 203 6 19 205 11 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 0 3 203 0 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 0 6 202 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 2 209 0 5 210 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 210 0 17 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 0 4 207 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 203 0 17 203 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill 12 202 19 13 202 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill 1 202 19 4 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill 13 204 19 14 207 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 1 -16 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 1 -9 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 1 1 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 1 12 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 3 -15 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 3 2 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 3 10 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 4 -14 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 4 1 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 4 3 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 4 9 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 4 11 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 5 -9 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 5 4 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 5 8 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 6 5 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 10 17 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 11 18 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 12 -6 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 12 14 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 14 -7 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 14 13 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 15 -13 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 15 -7 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 15 11 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 17 -11 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 17 -8 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 18 -10 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 18 12 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 18 18 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 1 -11 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 1 -11 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 1 10 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 1 10 202 2 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 3 -11 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 3 -11 202 3 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 3 9 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 3 9 202 3 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 4 -11 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -13 202 4 -11 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 4 8 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 4 202 4 8 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 5 5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 5 5 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 12 17 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 12 17 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 13 18 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 202 13 18 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 14 14 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 14 14 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 15 -8 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 15 -8 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 15 13 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 15 13 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 17 -10 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -10 202 17 -10 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 18 13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 18 13 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 3 14 205 3 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 206 3 14 206 3 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 17 2 205 18 minecraft:deepslate
execute if score #zs room matches 4 run fill 2 206 17 2 206 18 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 17 6 205 17 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 206 17 6 206 17 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 4 14 205 4 minecraft:stone
execute if score #zs room matches 4 run fill 13 206 4 14 206 4 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 17 5 205 18 minecraft:stone
execute if score #zs room matches 4 run fill 3 206 17 5 206 18 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 18 6 205 18 minecraft:stone
execute if score #zs room matches 4 run fill 6 206 18 6 206 18 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 3 -10 207 3 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 208 3 -10 208 3 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 3 -9 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -9 208 3 -9 208 4 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 4 -10 207 4 minecraft:stone
execute if score #zs room matches 4 run fill -10 208 4 -10 208 4 minecraft:tuff
execute if score #zs room matches 4 positioned -6 201 8 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 4 positioned 16 203 18 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned -14 203 1 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned -5 201 3 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned -9 201 10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 5 202 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -2 201 5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 16 203 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 run setblock 7 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -15 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -19 203 18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -10 204 1 minecraft:wall_torch[facing=south]
return 5
