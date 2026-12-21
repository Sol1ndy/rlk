# 구역 건설 (normal2_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -10 12 200 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 208 -10 0 210 -7 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 201 -6 0 203 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 -18 19 210 -18 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 -13 19 207 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 -18 19 207 -13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 205 -14 19 205 -11 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 210 -6 19 210 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 203 -13 19 206 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 9 209 -20 10 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 11 209 -20 13 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 14 201 -20 18 202 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 1 207 -20 2 209 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 3 202 -20 8 204 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -20 10 204 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 14 209 -1 15 209 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 5 208 -1 9 208 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 14 205 -1 15 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -19 14 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -18 13 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -17 7 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -11 5 201 -11 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -10 5 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -6 3 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -10 4 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -10 4 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -8 4 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -8 4 202 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -7 3 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -7 3 202 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -6 1 207 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 208 -6 1 208 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -7 1 207 -7 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -7 1 208 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -4 1 207 -4 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 -4 1 208 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 0 186 -20 5 199 -13 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 186 -19 4 186 -14 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 187 -19 4 188 -14 minecraft:lava
execute if score #zs room matches 3 run fill 1 189 -19 4 201 -14 minecraft:air
execute if score #zs room matches 3 positioned 5 202 -10 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 3 positioned 7 202 -15 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 3 positioned 1 201 -13 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 12 202 -17 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 3 positioned 3 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 9 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 8 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 5 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 18 205 -14 minecraft:wall_torch[facing=west]
return 4
