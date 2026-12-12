# 구역 건설 (first11_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -60 40 214 -41 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -60 59 214 -41 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -60 58 214 -60 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -41 58 214 -41 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -59 58 213 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 214 -59 58 214 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 53 205 -51 56 205 -50 minecraft:deepslate
execute if score #zs room matches 2 run fill 48 205 -50 51 205 -47 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 209 -52 40 209 -49 minecraft:andesite
execute if score #zs room matches 2 run fill 40 203 -56 40 203 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 -47 40 204 -47 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 215 -56 40 215 -56 minecraft:andesite
execute if score #zs room matches 2 run fill 40 203 -48 40 205 -47 minecraft:iron_ore
execute if score #zs room matches 2 run fill 59 205 -51 59 206 -49 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 207 -51 59 207 -48 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 213 -50 59 215 -49 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 211 -54 59 211 -54 minecraft:coal_ore
execute if score #zs room matches 2 run fill 59 202 -47 59 202 -43 minecraft:deepslate
execute if score #zs room matches 2 run fill 48 205 -60 51 208 -60 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 53 204 -60 55 204 -60 minecraft:coal_ore
execute if score #zs room matches 2 run fill 45 214 -60 48 215 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 50 207 -41 50 208 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 54 211 -41 55 212 -41 minecraft:iron_ore
execute if score #zs room matches 2 run fill 48 213 -41 49 215 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 215 -60 40 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 215 -60 59 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -60 58 215 -60 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -41 58 215 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 215 -59 58 215 -42 minecraft:air
execute if score #zs room matches 3 run fill 41 201 -59 41 204 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 41 205 -59 41 205 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 54 201 -59 58 204 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 54 205 -59 58 205 -45 minecraft:tuff
execute if score #zs room matches 3 run fill 42 201 -56 45 204 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 42 205 -56 45 205 -42 minecraft:tuff
execute if score #zs room matches 3 run fill 53 201 -56 53 204 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 53 205 -56 53 205 -46 minecraft:tuff
execute if score #zs room matches 3 run fill 46 201 -54 52 204 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 205 -54 52 205 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -45 48 204 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 205 -45 48 205 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -44 47 204 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 205 -44 47 205 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 -44 58 204 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 205 -44 58 205 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 -59 43 205 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 42 206 -59 43 206 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 -57 45 205 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 44 206 -57 45 206 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -56 46 205 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 206 -56 46 206 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 -56 52 205 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 51 206 -56 52 206 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -55 50 205 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 47 206 -55 50 206 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 -45 53 205 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 49 206 -45 53 206 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 -44 48 205 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 48 206 -44 48 206 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 54 201 -44 54 205 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 54 206 -44 54 206 -42 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 -59 48 206 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 44 207 -59 48 207 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -57 46 206 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 207 -57 46 207 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 -56 50 206 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 49 207 -56 50 207 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 -59 50 212 -57 minecraft:deepslate
execute if score #zs room matches 4 run fill 49 213 -59 50 213 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 -58 53 212 -57 minecraft:deepslate
execute if score #zs room matches 4 run fill 51 213 -58 53 213 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 -57 48 212 -56 minecraft:deepslate
execute if score #zs room matches 4 run fill 48 213 -57 48 213 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 -59 53 212 -59 minecraft:stone
execute if score #zs room matches 4 run fill 51 213 -59 53 213 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -57 47 212 -56 minecraft:stone
execute if score #zs room matches 4 run fill 47 213 -57 47 213 -56 minecraft:tuff
execute if score #zs room matches 4 positioned 44 206 -44 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 4 positioned 55 206 -53 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 49 206 -53 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 49 206 -48 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock 42 209 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 41 208 -59 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 positioned 48 207 -42 run function rlk:room/prop/m_pillar_a
return 5
