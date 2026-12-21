# 구역 건설 (root6_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -26 -10 200 -24 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 200 -23 -10 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 206 -25 -20 206 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 207 -31 -20 209 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -26 -20 207 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 202 -37 -20 205 -32 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 205 -32 -20 206 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -31 -1 202 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 -37 -1 202 -35 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 206 -28 -1 209 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -38 -1 201 -37 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 208 -33 -1 209 -33 minecraft:andesite
execute if score #zs room matches 2 run fill -4 204 -40 -2 206 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -10 207 -40 -8 209 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -10 208 -40 -10 210 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 201 -40 -16 203 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 207 -21 -11 208 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -3 208 -21 -3 208 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 210 -21 -1 210 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -11 201 -21 -11 201 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -10 201 -39 -9 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -39 -4 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -38 -10 201 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -38 -3 201 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -37 -11 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -37 -3 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -36 -18 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -35 -19 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -35 -15 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -35 -6 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -34 -4 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -33 -18 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -27 -19 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -39 -6 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -8 202 -39 -6 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -38 -9 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 -38 -9 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -38 -5 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -38 -5 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -37 -10 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -10 202 -37 -10 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -37 -4 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -37 -4 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -34 -18 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -34 -18 202 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -33 -19 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -33 -19 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -38 -11 206 -38 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 207 -38 -11 207 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -39 -11 206 -39 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -39 -11 207 -39 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -38 -13 206 -38 minecraft:stone
execute if score #zs room matches 2 run fill -13 207 -38 -13 207 -38 minecraft:tuff
execute if score #zs room matches 2 positioned -17 201 -37 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -2 201 -33 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -11 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -9 203 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -9 201 -34 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -19 205 -32 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -2 203 -23 minecraft:wall_torch[facing=west]
return 3
