# 구역 건설 (normal7_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 4 8 200 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 200 11 2 200 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 203 3 0 206 7 minecraft:tuff
execute if score #zs room matches 2 run fill 0 206 15 0 208 16 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 8 0 203 10 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 206 1 0 209 3 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 208 1 19 209 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 10 19 210 15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 210 9 19 210 10 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 208 1 19 210 4 minecraft:tuff
execute if score #zs room matches 2 run fill 19 206 13 19 209 15 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 209 8 19 210 10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 8 203 0 9 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 8 207 0 11 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 202 0 17 202 0 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 0 12 203 0 minecraft:tuff
execute if score #zs room matches 2 run fill 7 203 0 8 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 13 202 0 18 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 9 205 19 9 208 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 11 203 19 12 206 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 206 19 5 206 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 10 203 19 15 205 19 minecraft:andesite
execute if score #zs room matches 2 run fill 17 203 19 17 205 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 14 204 19 15 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 1 3 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 3 2 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 1 2 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 1 2 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 2 1 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 2 1 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 1 1 202 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 203 1 1 203 1 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 10 18 207 11 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 208 10 18 208 11 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 8 18 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 8 18 208 9 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 10 17 207 11 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 10 17 208 11 minecraft:tuff
execute if score #zs room matches 2 positioned 13 201 4 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 3 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 14 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 3 202 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 16 201 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 3 204 1 minecraft:wall_torch[facing=south]
return 3
