# 구역 건설 (normal5_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 -18 7 200 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill 4 200 -18 5 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 1 200 -11 5 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 9 200 -12 12 200 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 207 -6 0 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 202 -17 0 205 -16 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 209 -20 0 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 206 -20 0 206 -15 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 -18 19 210 -18 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 202 -18 19 203 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 -9 19 202 -6 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 210 -18 19 210 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 -14 19 208 -13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 5 208 -20 8 208 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 7 207 -20 10 209 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 9 210 -20 12 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 5 206 -20 9 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 16 206 -20 17 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 2 210 -20 4 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 4 204 -1 5 205 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 203 -1 9 205 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 16 206 -1 16 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -1 2 204 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill 5 205 -1 10 207 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 5 201 -1 7 201 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 16 201 -19 16 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -11 18 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -19 18 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 -19 18 202 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -14 16 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -14 16 202 -12 minecraft:tuff
execute if score #zs room matches 2 positioned 15 202 -11 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned 18 203 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 18 201 -9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 12 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 16 201 -4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 16 204 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 1 203 -19 minecraft:wall_torch[facing=east]
return 3
