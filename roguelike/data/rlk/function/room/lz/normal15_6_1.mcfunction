# 구역 건설 (normal15_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 9 200 11 13 200 14 minecraft:cobblestone
execute if score #zs room matches 3 run fill 8 200 0 12 200 2 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 200 17 12 200 18 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 210 -7 0 210 -2 minecraft:andesite
execute if score #zs room matches 3 run fill 0 202 -19 0 204 -18 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 207 -17 0 209 -14 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 203 -7 0 205 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 0 203 -18 0 204 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 19 204 -3 19 206 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 201 -19 19 202 -16 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 208 -17 19 210 -15 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 204 -17 19 207 -17 minecraft:andesite
execute if score #zs room matches 3 run fill 2 201 -20 4 201 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 13 206 -20 13 206 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 15 209 -20 15 209 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 9 204 -20 11 207 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 209 17 0 210 17 minecraft:tuff
execute if score #zs room matches 3 run fill 0 206 12 0 206 15 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 210 2 0 210 5 minecraft:tuff
execute if score #zs room matches 3 run fill 19 207 7 19 209 10 minecraft:andesite
execute if score #zs room matches 3 run fill 19 201 10 19 201 15 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 210 5 19 210 10 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 201 2 19 202 4 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 204 16 19 205 19 minecraft:tuff
execute if score #zs room matches 3 run fill 4 203 19 9 204 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 17 201 19 17 203 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 11 203 19 14 205 19 minecraft:andesite
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 8 201 -19 9 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -19 16 201 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -18 8 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 -18 17 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -17 15 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 13 201 -16 13 201 -8 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -15 6 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -14 7 201 -14 minecraft:tuff
execute if score #zs room matches 3 run fill 12 201 -9 12 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -8 7 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 -8 11 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -7 8 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -6 10 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 3 5 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 3 15 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 4 4 201 8 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 4 16 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 5 14 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 7 5 201 9 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -19 14 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 10 202 -19 14 202 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -18 9 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 9 202 -18 9 202 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -18 15 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 15 202 -18 15 202 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -17 13 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 10 202 -17 13 202 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 -16 12 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 11 202 -16 12 202 -10 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -14 10 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 8 202 -14 10 202 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -13 7 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 7 202 -13 7 202 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 -9 11 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 11 202 -9 11 202 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -8 8 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 8 202 -8 8 202 -8 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 6 5 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 5 202 6 5 202 6 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 2 2 206 3 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 207 2 2 207 3 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 -2 2 206 1 minecraft:stone
execute if score #zs room matches 3 run fill 1 207 -2 2 207 1 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -16 10 207 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 208 -16 10 208 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -8 10 207 -7 minecraft:stone
execute if score #zs room matches 3 run fill 9 208 -8 10 208 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 7 186 8 19 199 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 186 12 6 199 16 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 186 12 19 199 16 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 186 9 18 186 12 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 187 9 18 188 12 minecraft:lava
execute if score #zs room matches 5 run fill 8 189 9 18 201 12 minecraft:air
execute if score #zs room matches 5 run fill 1 186 13 5 186 15 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 187 13 5 188 15 minecraft:lava
execute if score #zs room matches 5 run fill 1 189 13 5 201 15 minecraft:air
execute if score #zs room matches 5 run fill 9 186 13 18 186 15 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 187 13 18 188 15 minecraft:lava
execute if score #zs room matches 6 run fill 9 189 13 18 201 15 minecraft:air
execute if score #zs room matches 6 positioned 17 201 16 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 8 203 -12 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 18 201 -1 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned 10 202 5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 6 201 14 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 6 202 -11 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 12 201 -6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 12 202 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 13 202 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 8 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 10 203 -13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 8 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 18 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 17 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 17 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 7 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 16 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 18 203 17 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 18 203 7 minecraft:wall_torch[facing=west]
return 7
