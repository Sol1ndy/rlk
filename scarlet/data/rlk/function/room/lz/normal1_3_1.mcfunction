# 구역 건설 (normal1_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -8 200 -20 -5 200 -18 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -5 200 -18 -3 200 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 202 -27 -20 205 -22 minecraft:andesite
execute if score #zs room matches 3 run fill -20 209 -40 -20 210 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -20 208 -24 -20 209 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 205 -37 -1 205 -33 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 201 -25 -1 201 -23 minecraft:tuff
execute if score #zs room matches 3 run fill -1 206 -23 -1 206 -23 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -16 203 -40 -11 203 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -19 201 -40 -15 203 -40 minecraft:tuff
execute if score #zs room matches 3 run fill -12 208 -40 -9 209 -40 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 204 -40 -17 204 -40 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 -16 -20 203 -13 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 201 -11 -20 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -20 204 -13 -20 204 -8 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 206 -4 -20 208 -4 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 209 -7 -20 210 -4 minecraft:andesite
execute if score #zs room matches 3 run fill -1 201 -16 -1 204 -12 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 205 -20 -1 207 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 206 -17 -1 206 -17 minecraft:deepslate
execute if score #zs room matches 3 run fill -1 209 -13 -1 210 -12 minecraft:copper_ore
execute if score #zs room matches 3 run fill -1 208 -7 -1 210 -3 minecraft:coal_ore
execute if score #zs room matches 3 run fill -1 208 -16 -1 208 -13 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -17 205 -1 -14 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -2 201 -1 -1 204 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -19 210 -1 -16 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -13 201 -1 -11 202 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -8 203 -1 -5 203 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 3 run fill -12 201 -34 -10 201 -34 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 -33 -12 201 -33 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 -33 -10 201 -32 minecraft:tuff
execute if score #zs room matches 3 run fill -13 201 -32 -13 201 -29 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 -31 -9 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -28 -10 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 -11 -11 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -10 -9 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -9 -12 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -9 -9 201 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -8 -8 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -5 -9 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -4 -10 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -3 -11 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -33 -11 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -33 -11 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -32 -12 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 -32 -12 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -31 -10 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -10 202 -31 -10 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -9 -10 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -9 -10 202 -8 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -7 -11 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -7 -11 202 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -12 -8 206 -11 minecraft:stone
execute if score #zs room matches 4 run fill -9 207 -12 -8 207 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -7 -9 207 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 208 -7 -9 208 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -6 -11 207 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 208 -6 -11 208 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -5 -10 207 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 208 -5 -10 208 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -30 -11 207 -29 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -30 -11 208 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -8 186 -40 -1 199 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 186 -9 -14 199 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -7 186 -39 -2 186 -34 minecraft:deepslate
execute if score #zs room matches 5 run fill -7 187 -39 -2 188 -34 minecraft:lava
execute if score #zs room matches 6 run fill -7 189 -39 -2 201 -34 minecraft:air
execute if score #zs room matches 6 run fill -19 186 -8 -15 186 -2 minecraft:deepslate
execute if score #zs room matches 6 run fill -19 187 -8 -15 188 -2 minecraft:lava
execute if score #zs room matches 6 run fill -19 189 -8 -15 201 -2 minecraft:air
execute if score #zs room matches 6 positioned -13 202 -33 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -17 201 -25 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -15 201 -19 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned -3 201 -29 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned -4 201 -25 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned -14 201 -10 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -14 201 -30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -12 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -7 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -7 201 -33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -3 201 -36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -11 203 -33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock -19 203 -38 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -12 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -19 203 -12 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -19 203 -9 minecraft:wall_torch[facing=east]
return 7
