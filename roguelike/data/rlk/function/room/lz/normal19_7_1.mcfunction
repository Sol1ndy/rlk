# 구역 건설 (normal19_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 -47 -13 200 -46 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 200 -59 -11 200 -58 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 -48 -20 203 -48 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -58 -20 210 -53 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 206 -56 -20 208 -54 minecraft:tuff
execute if score #zs room matches 2 run fill -20 203 -52 -20 205 -52 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 208 -46 -20 209 -46 minecraft:tuff
execute if score #zs room matches 2 run fill -20 206 -48 -20 208 -46 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -46 -1 208 -42 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 206 -55 -1 206 -53 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 -56 -1 205 -51 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 210 -55 -1 210 -54 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 208 -58 -1 210 -53 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -46 -1 202 -43 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 210 -60 -14 210 -60 minecraft:copper_ore
execute if score #zs room matches 2 run fill -18 205 -60 -16 207 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 204 -60 -10 205 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 205 -41 -8 207 -41 minecraft:coal_ore
execute if score #zs room matches 2 run fill -6 207 -41 -4 208 -41 minecraft:coal_ore
execute if score #zs room matches 2 run fill -16 209 -41 -11 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -9 207 -41 -9 209 -41 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -3 206 -41 -2 208 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -45 -6 201 -45 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -44 -15 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -44 -6 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -43 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -43 -5 201 -43 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -44 -7 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -44 -7 202 -44 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -43 -10 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -43 -10 202 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -43 -7 207 -43 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 208 -43 -7 208 -43 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -42 -7 207 -42 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 -42 -7 208 -42 minecraft:tuff
execute if score #zs room matches 2 positioned -5 201 -56 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -18 201 -48 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -11 201 -59 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -3 201 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -2 203 -46 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 203 -51 minecraft:wall_torch[facing=west]
return 3
