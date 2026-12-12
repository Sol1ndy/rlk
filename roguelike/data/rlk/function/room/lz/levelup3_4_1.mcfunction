# 구역 건설 (levelup3_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -36 200 33 -35 200 35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 33 -40 203 33 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 202 34 -40 203 37 minecraft:copper_ore
execute if score #zs room matches 2 run fill -40 205 24 -40 206 26 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -21 208 23 -21 210 23 minecraft:andesite
execute if score #zs room matches 2 run fill -21 205 38 -21 205 38 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 35 -21 210 38 minecraft:andesite
execute if score #zs room matches 2 run fill -28 209 20 -25 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill -22 208 20 -21 208 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -25 201 20 -25 203 20 minecraft:andesite
execute if score #zs room matches 2 run fill -27 210 20 -25 210 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -38 204 20 -33 205 20 minecraft:tuff
execute if score #zs room matches 2 run fill -29 205 20 -24 205 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -39 201 39 -34 203 39 minecraft:iron_ore
execute if score #zs room matches 2 run fill -37 206 39 -37 208 39 minecraft:andesite
execute if score #zs room matches 2 run fill -30 210 39 -28 210 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill -25 207 39 -22 208 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill -25 203 39 -22 205 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -25 201 30 -24 201 31 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 31 -22 201 32 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 32 -25 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 33 -22 201 33 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 35 -26 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 36 -30 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -24 201 32 -24 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -24 202 32 -24 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -23 201 33 -23 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -23 202 33 -23 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -22 201 34 -22 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -22 202 34 -22 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 35 -25 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -25 202 35 -25 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -29 201 36 -26 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -29 202 36 -26 202 36 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 37 -26 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -26 202 37 -26 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 37 -27 207 38 minecraft:stone
execute if score #zs room matches 2 run fill -31 208 37 -27 208 38 minecraft:tuff
execute if score #zs room matches 2 positioned -36 201 26 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -37 201 37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -37 201 25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -33 201 21 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -33 201 25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -32 201 37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -34 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -22 203 22 minecraft:wall_torch[facing=west]
return 3
