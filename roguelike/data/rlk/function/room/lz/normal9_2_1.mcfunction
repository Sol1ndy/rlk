# 구역 건설 (normal9_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 14 200 -28 15 200 -26 minecraft:gravel
execute if score #zs room matches 2 run fill 15 200 -30 16 200 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 207 -33 0 210 -28 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 203 -40 0 204 -37 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -36 0 204 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 -27 19 209 -25 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 207 -30 19 207 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -36 19 205 -32 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 209 -38 19 210 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 4 207 -40 9 209 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill 4 202 -40 5 203 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill 14 208 -40 15 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 17 209 -40 18 210 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill 8 208 -40 10 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -21 10 204 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 7 210 -21 11 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 12 204 -21 16 204 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 3 206 -21 6 209 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 206 -21 16 208 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill 17 204 -21 19 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -35 8 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -34 5 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -33 2 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -33 5 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -32 1 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -27 2 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -27 4 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -33 4 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 -33 4 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -32 2 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -32 2 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -27 3 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 -27 3 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:tuff
execute if score #zs room matches 2 positioned 15 201 -28 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 16 201 -22 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 15 201 -33 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 18 201 -31 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 2 positioned 12 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 14 201 -24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 13 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 16 201 -38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 18 203 -37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 8 203 -39 minecraft:wall_torch[facing=south]
return 3
