# 구역 건설 (levelup8_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -48 200 -10 -47 200 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -55 200 -12 -51 200 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 208 -18 -60 210 -16 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 201 -7 -60 201 -5 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 208 -7 -60 210 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -41 207 -8 -41 210 -8 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 208 -11 -41 210 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -41 207 -18 -41 209 -14 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 205 -10 -41 207 -5 minecraft:coal_ore
execute if score #zs room matches 2 run fill -49 205 -20 -49 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -48 208 -20 -48 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -59 204 -20 -58 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -43 203 -20 -43 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -52 203 -20 -49 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 -20 -55 210 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -48 203 -1 -44 205 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -58 203 -1 -56 205 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -48 207 -1 -43 210 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -47 209 -1 -47 209 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -48 205 -1 -46 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -5 -42 201 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -43 201 -7 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -59 201 -10 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned -55 201 -9 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned -59 201 -7 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -58 201 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -43 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -50 201 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -58 201 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -42 203 -12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -57 203 -19 minecraft:wall_torch[facing=south]
return 3
