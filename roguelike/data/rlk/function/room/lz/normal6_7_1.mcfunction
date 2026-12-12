# 구역 건설 (normal6_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 52 200 -34 53 200 -33 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 209 -34 40 209 -33 minecraft:copper_ore
execute if score #zs room matches 2 run fill 40 206 -33 40 207 -31 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 207 -25 40 208 -24 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 204 -38 59 204 -35 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 205 -31 59 206 -30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 209 -27 59 210 -25 minecraft:copper_ore
execute if score #zs room matches 2 run fill 59 204 -38 59 204 -35 minecraft:coal_ore
execute if score #zs room matches 2 run fill 43 209 -40 46 210 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill 46 201 -40 49 201 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 43 205 -40 48 205 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 58 209 -40 58 210 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 206 -21 48 206 -21 minecraft:copper_ore
execute if score #zs room matches 2 run fill 53 201 -21 54 203 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 48 210 -21 52 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 50 202 -21 51 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 54 205 -21 56 206 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill 41 203 -21 43 206 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 201 -39 41 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 47 201 -39 48 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 48 201 -38 48 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -35 41 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -35 47 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -34 45 201 -34 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -33 42 201 -33 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -26 44 201 -26 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -25 41 201 -25 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 -25 43 201 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -39 46 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 -39 46 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -38 41 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 -38 41 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 47 201 -38 47 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 47 202 -38 47 202 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -35 45 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 -35 45 202 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -25 42 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 -25 42 202 -22 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -24 41 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 -24 41 202 -22 minecraft:tuff
execute if score #zs room matches 2 positioned 53 201 -39 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned 56 201 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 58 201 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 42 203 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 58 201 -36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 41 205 -23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 50 203 -39 minecraft:wall_torch[facing=south]
return 3
