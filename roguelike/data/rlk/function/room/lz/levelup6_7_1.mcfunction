# 구역 건설 (levelup6_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 210 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 209 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -57 201 -4 -53 201 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -54 201 -17 -51 201 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -47 201 -10 -43 201 -9 minecraft:gravel
execute if score #zs room matches 2 run fill -60 201 -16 -60 204 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 205 -10 -60 205 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -60 208 -20 -60 208 -17 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 207 -20 -60 209 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 203 -5 -60 203 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 210 -18 -41 211 -16 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 204 -17 -41 204 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 209 -6 -41 210 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -41 209 -4 -41 209 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 202 -12 -41 204 -12 minecraft:iron_ore
execute if score #zs room matches 2 run fill -48 208 -20 -44 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -57 210 -20 -55 211 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -58 207 -20 -53 208 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -56 201 -20 -56 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -53 208 -20 -53 211 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -57 206 -20 -54 206 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -48 201 -1 -44 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -53 211 -1 -53 211 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -44 202 -1 -42 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -46 205 -1 -43 206 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 211 -20 -60 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 211 -20 -41 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -20 -42 211 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -1 -42 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 211 -19 -42 211 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -45 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -14 -46 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -45 201 -13 -43 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -8 -42 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -2 -50 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -44 202 -19 -42 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -44 202 -17 -44 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -45 202 -14 -45 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -43 201 -14 -43 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -43 202 -14 -43 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -13 -42 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -42 202 -13 -42 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -43 201 -17 -42 202 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -43 203 -17 -42 203 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -14 -42 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -42 203 -14 -42 203 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -48 201 -2 -46 207 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill -48 208 -2 -46 208 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -49 201 -2 -49 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -49 208 -2 -49 208 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -59 202 -19 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -42 202 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -54 202 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -59 204 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -59 204 -13 minecraft:wall_torch[facing=east]
return 3
