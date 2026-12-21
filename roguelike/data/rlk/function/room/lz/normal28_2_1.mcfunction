# 구역 건설 (normal28_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -11 200 -17 -9 200 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill 13 200 -16 14 200 -13 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 200 -15 1 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 7 200 -14 9 200 -12 minecraft:deepslate
execute if score #zs room matches 3 run fill 5 200 -10 8 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -20 203 -6 -20 203 -6 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 208 -18 -20 208 -14 minecraft:cobblestone
execute if score #zs room matches 3 run fill -10 208 -20 -10 208 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill -8 205 -20 -3 208 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -19 202 -20 -17 203 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -14 208 -1 -9 210 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -3 206 -1 -2 206 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -9 210 -1 -7 210 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 208 -3 19 210 -3 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 207 -5 19 209 -3 minecraft:andesite
execute if score #zs room matches 3 run fill 19 207 -17 19 209 -14 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 208 -19 19 210 -14 minecraft:andesite
execute if score #zs room matches 3 run fill 19 209 -8 19 210 -3 minecraft:deepslate
execute if score #zs room matches 3 run fill 4 201 -20 5 204 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 207 -20 16 209 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 3 207 -20 8 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 9 207 -20 9 208 -20 minecraft:andesite
execute if score #zs room matches 3 run fill 10 205 -20 13 208 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 1 201 -1 5 201 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 206 -1 19 207 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 17 210 -1 18 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -13 -16 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -8 -18 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -7 -17 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -7 5 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 -5 3 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 -4 -1 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -4 3 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -6 -18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -6 -18 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 -4 2 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 0 202 -4 2 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -12 -9 205 -11 minecraft:stone
execute if score #zs room matches 4 run fill -10 206 -12 -9 206 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -11 -11 205 -10 minecraft:stone
execute if score #zs room matches 4 run fill -11 206 -11 -11 206 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -10 -10 205 -10 minecraft:stone
execute if score #zs room matches 4 run fill -10 206 -10 -10 206 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 -19 1 206 -19 minecraft:stone
execute if score #zs room matches 4 run fill -2 207 -19 1 207 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -12 -16 207 -11 minecraft:stone
execute if score #zs room matches 4 run fill -17 208 -12 -16 208 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 5 186 -20 10 199 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 186 -19 9 186 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 187 -19 9 188 -11 minecraft:lava
execute if score #zs room matches 5 run fill 6 189 -19 9 201 -11 minecraft:air
execute if score #zs room matches 5 positioned 9 201 -10 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned -19 203 -5 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 14 201 -17 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned -14 201 -6 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 14 201 -7 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 0 203 -4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -7 201 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 16 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 17 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -19 203 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -1 201 -9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -17 204 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 4 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -10 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -13 203 -19 minecraft:wall_torch[facing=south]
return 6
