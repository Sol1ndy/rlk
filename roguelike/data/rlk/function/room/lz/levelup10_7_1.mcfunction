# 구역 건설 (levelup10_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 206 30 20 209 32 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 201 34 20 203 36 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 20 203 30 20 203 32 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 201 21 39 202 23 minecraft:tuff
execute if score #zs room matches 2 run fill 39 206 22 39 209 27 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 202 20 39 204 24 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 39 210 35 39 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 22 209 20 22 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill 23 209 20 27 210 20 minecraft:tuff
execute if score #zs room matches 2 run fill 27 209 20 32 210 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 25 209 20 25 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill 34 210 39 38 210 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 22 208 39 24 210 39 minecraft:iron_ore
execute if score #zs room matches 2 run fill 22 209 39 25 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 26 208 39 30 208 39 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 26 201 39 31 203 39 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 30 201 21 31 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 24 21 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 24 29 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 25 28 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 26 25 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 27 22 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 34 23 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 21 24 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 202 21 24 202 23 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 21 29 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 21 29 202 23 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 22 27 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 25 202 22 27 202 24 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 24 24 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 22 202 24 24 202 25 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 24 28 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 24 28 202 24 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 25 25 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 25 202 25 25 202 25 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 21 26 207 21 minecraft:deepslate
execute if score #zs room matches 2 run fill 25 208 21 26 208 21 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 21 27 207 21 minecraft:stone
execute if score #zs room matches 2 run fill 27 208 21 27 208 21 minecraft:tuff
execute if score #zs room matches 2 positioned 25 201 38 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 34 201 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 22 201 35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 27 201 30 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 21 204 30 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 33 203 21 minecraft:wall_torch[facing=south]
return 3
