# 구역 건설 (levelup4_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 51 200 31 53 200 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 44 200 37 45 200 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 203 34 40 206 34 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 203 32 40 204 32 minecraft:iron_ore
execute if score #zs room matches 2 run fill 40 204 24 40 205 29 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 209 35 59 210 36 minecraft:andesite
execute if score #zs room matches 2 run fill 59 203 25 59 203 26 minecraft:tuff
execute if score #zs room matches 2 run fill 59 208 29 59 210 30 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 201 21 59 201 22 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 45 201 20 48 202 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 51 202 20 53 203 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 53 208 20 54 209 20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 48 207 39 49 208 39 minecraft:andesite
execute if score #zs room matches 2 run fill 51 209 39 56 210 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 55 201 39 58 203 39 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 39 47 201 39 minecraft:andesite
execute if score #zs room matches 2 run fill 47 203 39 51 204 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 52 204 39 54 205 39 minecraft:tuff
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 50 201 21 58 201 22 minecraft:tuff
execute if score #zs room matches 2 run fill 49 201 22 49 201 24 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 23 50 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 53 201 23 58 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 25 52 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 26 58 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 27 57 201 27 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 28 55 201 28 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 23 52 206 24 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 23 52 207 24 minecraft:tuff
execute if score #zs room matches 2 positioned 50 201 36 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 2 positioned 57 202 25 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 51 202 25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 58 201 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 46 201 29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 45 201 26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 42 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 56 204 38 minecraft:wall_torch[facing=north]
return 3
