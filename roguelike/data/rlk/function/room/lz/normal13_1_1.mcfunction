# 구역 건설 (normal13_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 208 -20 0 210 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 206 -14 0 209 -9 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 -19 0 208 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 0 207 -10 0 209 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 208 -8 0 210 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 205 -13 0 208 -8 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 203 -8 19 206 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 203 -11 19 205 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 -9 19 210 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 -6 19 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 -7 19 210 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 19 206 -6 19 206 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 13 210 -20 17 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 12 206 -20 13 209 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 9 209 -20 9 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 205 -20 10 206 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 11 207 -20 15 209 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 3 209 -1 6 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 7 204 -1 8 204 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 4 205 -1 7 208 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 16 202 -1 16 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 13 203 -1 16 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 9 207 -1 11 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -19 3 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -14 5 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -11 2 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -11 5 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -9 4 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -5 7 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -3 6 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -2 2 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -11 4 207 -11 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 208 -11 4 208 -11 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -10 4 207 -10 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 -10 4 208 -10 minecraft:tuff
execute if score #zs room matches 2 positioned 3 202 -5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 7 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 14 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 14 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 14 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 18 203 -3 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 18 205 -14 minecraft:wall_torch[facing=west]
return 3
