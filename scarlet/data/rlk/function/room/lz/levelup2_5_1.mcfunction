# 구역 건설 (levelup2_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 -29 -51 200 -27 minecraft:deepslate
execute if score #zs room matches 2 run fill -49 200 -33 -45 200 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 207 -29 -60 209 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 208 -23 -60 209 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill -60 201 -36 -60 202 -33 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 203 -36 -60 206 -35 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 201 -28 -60 204 -24 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 208 -36 -41 210 -32 minecraft:tuff
execute if score #zs room matches 2 run fill -41 210 -25 -41 210 -23 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 201 -32 -41 204 -29 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 206 -32 -41 206 -29 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 208 -25 -41 209 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 201 -22 -41 202 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 209 -40 -57 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -50 209 -40 -50 209 -40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -58 207 -40 -53 210 -40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -55 201 -40 -54 203 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill -55 202 -21 -53 203 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -35 -56 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -34 -55 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -33 -55 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -27 -56 201 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -26 -57 201 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -23 -58 201 -23 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -34 -57 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -34 -57 202 -33 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -33 -56 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -33 -56 202 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -27 -57 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 -27 -57 202 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -26 -58 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 202 -26 -58 202 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -25 -59 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -25 -59 202 -24 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -32 -57 202 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 203 -32 -57 203 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -27 -58 202 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 203 -27 -58 203 -27 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -26 -59 202 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 203 -26 -59 203 -26 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 -39 -50 205 -38 minecraft:deepslate
execute if score #zs room matches 2 run fill -51 206 -39 -50 206 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -39 -52 205 -38 minecraft:stone
execute if score #zs room matches 2 run fill -54 206 -39 -52 206 -38 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -37 -55 207 -37 minecraft:deepslate
execute if score #zs room matches 2 run fill -56 208 -37 -55 208 -37 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -36 -55 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill -56 208 -36 -55 208 -36 minecraft:tuff
execute if score #zs room matches 2 positioned -59 201 -39 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -52 201 -35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -56 203 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -43 201 -24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -45 201 -31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -51 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -42 203 -33 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -42 203 -22 minecraft:wall_torch[facing=west]
return 3
