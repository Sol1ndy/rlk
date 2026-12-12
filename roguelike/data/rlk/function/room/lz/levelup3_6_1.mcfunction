# 구역 건설 (levelup3_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -47 200 -16 -46 200 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill -51 200 -11 -47 200 -8 minecraft:gravel
execute if score #zs room matches 2 run fill -60 207 -6 -60 209 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 -11 -60 210 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 -8 -60 210 -4 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 204 -18 -60 207 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -60 202 -19 -60 202 -18 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 204 -15 -41 206 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -41 201 -4 -41 201 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 201 -8 -41 201 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -58 209 -20 -54 210 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -46 204 -20 -43 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 -20 -56 210 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -51 210 -1 -47 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -50 210 -1 -50 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -44 206 -1 -41 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -50 204 -1 -49 207 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -51 207 -1 -51 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -10 -42 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -43 201 -17 -42 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -43 202 -17 -42 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -14 -44 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -44 202 -14 -44 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -10 -56 206 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -57 207 -10 -56 207 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -11 -56 206 -11 minecraft:stone
execute if score #zs room matches 2 run fill -57 207 -11 -56 207 -11 minecraft:tuff
execute if score #zs room matches 2 positioned -43 202 -9 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -59 201 -5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -53 201 -2 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -43 201 -4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -48 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -50 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -59 203 -13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -55 203 -19 minecraft:wall_torch[facing=south]
return 3
