# 구역 건설 (normal10_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -35 -8 200 -34 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -17 200 -39 -16 200 -36 minecraft:gravel
execute if score #zs room matches 2 run fill -20 210 -31 -20 210 -26 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -31 -20 202 -29 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -31 -20 209 -26 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -26 -20 204 -23 minecraft:andesite
execute if score #zs room matches 2 run fill -20 207 -36 -20 210 -36 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 203 -27 -1 205 -23 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 209 -37 -1 210 -32 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 205 -25 -1 206 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 208 -21 -1 208 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -18 201 -40 -16 203 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 204 -40 -7 206 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 210 -40 -1 210 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -3 206 -40 -2 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -16 201 -21 -13 201 -21 minecraft:iron_ore
execute if score #zs room matches 2 run fill -7 206 -21 -6 208 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -3 202 -21 -2 204 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 208 -21 -10 209 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -12 201 -21 -12 201 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill -9 210 -21 -4 210 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -25 -12 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -24 -15 201 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -24 -12 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -24 -13 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -24 -13 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -23 -15 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -23 -15 202 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -22 -15 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 203 -22 -15 203 -22 minecraft:tuff
execute if score #zs room matches 2 positioned -7 201 -22 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -14 203 -24 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -10 201 -25 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -16 201 -37 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -16 201 -30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -6 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -10 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -9 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -19 203 -39 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -7 205 -39 minecraft:wall_torch[facing=south]
return 3
