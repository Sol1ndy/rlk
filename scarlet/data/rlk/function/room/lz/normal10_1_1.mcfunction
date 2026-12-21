# 구역 건설 (normal10_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -10 -8 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 204 -15 -20 207 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 205 -16 -20 208 -12 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 203 -20 -20 203 -15 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 201 -7 -20 202 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -7 -20 210 -3 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -19 -20 210 -14 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 205 -17 -1 206 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 208 -8 -1 210 -5 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 208 -5 -1 209 -2 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 204 -18 -1 206 -13 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 201 -15 -1 202 -14 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 203 -10 -1 203 -9 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -9 201 -20 -6 202 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -16 209 -20 -15 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -11 201 -20 -7 203 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -17 202 -20 -12 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 201 -20 -10 204 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -3 207 -20 -1 210 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -6 201 -1 -6 202 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -7 204 -1 -6 207 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -12 206 -1 -7 207 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -12 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -18 -11 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -15 -12 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -15 -4 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -14 -15 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -11 -19 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -10 -16 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -6 -2 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -5 -4 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -19 -13 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -19 -13 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -18 -13 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -18 -13 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 202 -17 -12 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -16 -14 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -16 -14 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 -14 -16 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -13 -19 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -13 -19 202 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -12 -17 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -12 -17 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -19 -16 202 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 203 -19 -16 203 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -18 -19 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 203 -18 -19 203 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -18 -15 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 203 -18 -15 203 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -17 -14 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 203 -17 -14 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -14 -17 202 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 203 -14 -17 203 -13 minecraft:tuff
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -19 201 -8 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -11 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -11 201 -9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -4 202 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -2 204 -14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -11 203 -19 minecraft:wall_torch[facing=south]
return 3
