# 구역 건설 (root2_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -30 -3 200 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -25 -20 208 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 -36 -20 208 -35 minecraft:andesite
execute if score #zs room matches 2 run fill -20 203 -40 -20 205 -36 minecraft:andesite
execute if score #zs room matches 2 run fill -20 205 -39 -20 205 -37 minecraft:andesite
execute if score #zs room matches 2 run fill -20 204 -37 -20 204 -32 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -40 -20 203 -36 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 204 -32 -1 204 -29 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 204 -36 -1 204 -32 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 205 -36 -1 207 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 204 -40 -15 207 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 208 -40 -4 209 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -13 205 -40 -11 208 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 208 -40 -1 210 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 210 -21 -6 210 -21 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -14 206 -21 -13 206 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -4 209 -21 -2 210 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -7 201 -21 -7 203 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 204 -21 -4 206 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -6 210 -21 -5 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -15 201 -38 -14 201 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -37 -15 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -36 -16 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -35 -17 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -27 -18 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -26 -17 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -39 -17 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -39 -17 202 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -38 -16 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 -38 -16 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -25 -18 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -25 -18 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -39 -11 207 -39 minecraft:stone
execute if score #zs room matches 2 run fill -16 208 -39 -11 208 -39 minecraft:tuff
execute if score #zs room matches 2 positioned -8 201 -37 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -7 201 -31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -13 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -16 201 -32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -19 205 -24 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 205 -25 minecraft:wall_torch[facing=east]
return 3
