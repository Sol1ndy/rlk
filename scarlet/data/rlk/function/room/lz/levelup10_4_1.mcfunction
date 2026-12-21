# 구역 건설 (levelup10_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 53 200 -12 54 200 -9 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 206 -20 40 208 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 40 208 -9 40 210 -4 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 40 209 -13 40 210 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 59 208 -5 59 210 -4 minecraft:iron_ore
execute if score #zs room matches 2 run fill 59 209 -20 59 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 201 -6 59 202 -2 minecraft:andesite
execute if score #zs room matches 2 run fill 59 201 -19 59 203 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 59 204 -1 59 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 204 -17 59 206 -13 minecraft:tuff
execute if score #zs room matches 2 run fill 56 207 -20 57 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 46 206 -20 50 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 52 210 -20 55 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 46 204 -20 48 205 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 52 209 -20 57 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 202 -1 43 205 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 51 204 -1 52 206 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 44 204 -1 46 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 -1 46 202 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 58 204 -1 59 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 43 201 -15 43 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -14 42 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 44 201 -14 45 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 45 201 -13 45 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 -11 44 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 -12 44 206 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill 43 207 -12 44 207 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 43 201 -13 44 206 -13 minecraft:stone
execute if score #zs room matches 2 run fill 43 207 -13 44 207 -13 minecraft:tuff
execute if score #zs room matches 2 positioned 41 201 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 41 201 -2 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 56 201 -13 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 2 positioned 41 201 -8 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 50 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 43 201 -7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 41 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 41 203 -19 minecraft:wall_torch[facing=south]
return 3
