# 구역 건설 (normal11_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 29 -30 200 30 minecraft:gravel
execute if score #zs room matches 2 run fill -38 200 26 -37 200 29 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 35 -40 210 39 minecraft:andesite
execute if score #zs room matches 2 run fill -40 205 34 -40 206 39 minecraft:tuff
execute if score #zs room matches 2 run fill -40 205 36 -40 206 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 30 -40 208 31 minecraft:tuff
execute if score #zs room matches 2 run fill -21 210 27 -21 210 29 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -21 203 31 -21 205 35 minecraft:tuff
execute if score #zs room matches 2 run fill -21 208 22 -21 208 26 minecraft:tuff
execute if score #zs room matches 2 run fill -24 206 20 -22 206 20 minecraft:tuff
execute if score #zs room matches 2 run fill -36 206 20 -35 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill -34 202 20 -32 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -38 201 39 -35 203 39 minecraft:andesite
execute if score #zs room matches 2 run fill -37 207 39 -37 209 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill -37 205 39 -33 205 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -29 201 35 -27 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 36 -22 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 38 -30 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -34 207 38 -30 207 38 minecraft:tuff
execute if score #zs room matches 2 positioned -23 201 23 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -37 201 34 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -39 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -35 201 25 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -34 201 37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -39 203 33 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -39 203 35 minecraft:wall_torch[facing=east]
return 3
