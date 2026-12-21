# 구역 건설 (normal3_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 53 53 200 56 minecraft:gravel
execute if score #zs room matches 2 run fill 55 200 51 56 200 52 minecraft:cobblestone
execute if score #zs room matches 2 run fill 51 200 41 54 200 42 minecraft:gravel
execute if score #zs room matches 2 run fill 51 200 43 53 200 46 minecraft:gravel
execute if score #zs room matches 2 run fill 40 201 40 40 202 42 minecraft:iron_ore
execute if score #zs room matches 2 run fill 40 201 45 40 201 45 minecraft:iron_ore
execute if score #zs room matches 2 run fill 59 205 47 59 206 48 minecraft:tuff
execute if score #zs room matches 2 run fill 59 207 48 59 210 53 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 203 54 59 205 57 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 209 57 59 210 59 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 202 49 59 204 52 minecraft:iron_ore
execute if score #zs room matches 2 run fill 44 208 40 48 210 40 minecraft:tuff
execute if score #zs room matches 2 run fill 43 204 40 48 207 40 minecraft:copper_ore
execute if score #zs room matches 2 run fill 57 201 40 57 201 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 203 40 45 203 40 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 202 59 59 205 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 48 209 59 52 210 59 minecraft:copper_ore
execute if score #zs room matches 2 run fill 55 201 59 59 202 59 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 43 201 41 43 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 46 45 201 46 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 47 45 201 51 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 51 44 201 51 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 41 42 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 41 42 202 42 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 43 42 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 43 42 202 45 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 46 43 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 43 202 46 43 202 46 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 47 44 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 44 202 47 44 202 50 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 48 41 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 48 41 202 50 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 49 43 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 49 43 202 50 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 43 41 202 47 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 203 43 41 203 47 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 46 42 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 203 46 42 203 48 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 47 43 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 43 203 47 43 203 48 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:deepslate
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:tuff
execute if score #zs room matches 2 positioned 45 201 52 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 2 positioned 41 204 43 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned 55 201 53 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 48 201 56 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 49 201 51 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 42 201 52 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 57 201 45 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 58 203 51 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 41 205 49 minecraft:wall_torch[facing=east]
return 3
