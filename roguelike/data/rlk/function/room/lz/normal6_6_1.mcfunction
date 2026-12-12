# 구역 건설 (normal6_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 54 200 -15 57 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill 40 210 -4 40 210 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 201 -19 40 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 40 202 -5 40 203 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 40 210 -15 40 210 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 201 -19 40 201 -15 minecraft:iron_ore
execute if score #zs room matches 2 run fill 59 202 -10 59 205 -9 minecraft:andesite
execute if score #zs room matches 2 run fill 59 209 -20 59 210 -17 minecraft:andesite
execute if score #zs room matches 2 run fill 59 207 -13 59 209 -12 minecraft:andesite
execute if score #zs room matches 2 run fill 55 208 -20 57 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 53 209 -20 57 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 51 202 -20 56 203 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 47 210 -20 49 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 48 207 -1 52 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 52 205 -1 56 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 54 209 -1 56 210 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 45 208 -1 45 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 57 201 -12 58 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -11 56 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -9 55 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 -5 54 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 -4 56 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -3 58 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 -9 56 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 56 202 -9 56 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -8 58 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 57 202 -8 58 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 -11 58 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill 57 208 -11 58 208 -9 minecraft:tuff
execute if score #zs room matches 2 positioned 52 201 -2 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 2 positioned 41 201 -6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 44 201 -9 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 46 201 -5 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 56 202 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 53 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 45 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 57 201 -14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 58 204 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 41 204 -13 minecraft:wall_torch[facing=east]
return 3
