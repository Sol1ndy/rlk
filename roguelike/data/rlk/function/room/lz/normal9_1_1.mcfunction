# 구역 건설 (normal9_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 2 200 -14 6 200 -13 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 200 -13 5 200 -11 minecraft:gravel
execute if score #zs room matches 2 run fill 0 202 -17 0 202 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 201 -8 0 203 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 209 -14 0 209 -14 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -11 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 -3 19 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 -19 19 210 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -5 19 210 -3 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 11 210 -20 14 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 1 208 -20 6 210 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 3 202 -20 4 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 10 209 -20 13 209 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 3 206 -20 3 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 17 203 -20 18 204 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 11 210 -1 15 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 14 202 -1 18 203 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 3 202 -1 8 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 210 -1 9 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 203 -1 12 203 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 14 203 -1 16 203 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -5 4 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -4 16 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -3 17 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -4 9 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -4 9 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -6 2 205 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 206 -6 2 206 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -7 2 205 -7 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -7 2 206 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -4 2 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -4 2 206 -2 minecraft:tuff
execute if score #zs room matches 2 positioned 1 201 -19 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 2 positioned 5 201 -11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 17 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 15 201 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 12 202 -4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 18 203 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 17 203 -19 minecraft:wall_torch[facing=south]
return 3
