# 구역 건설 (normal13_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -60 40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -41 58 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 -58 53 200 -55 minecraft:deepslate
execute if score #zs room matches 2 run fill 42 200 -49 46 200 -48 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 203 -51 40 205 -48 minecraft:tuff
execute if score #zs room matches 2 run fill 40 209 -53 40 210 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 205 -55 40 207 -51 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 201 -59 40 201 -56 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 210 -47 40 210 -43 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 -42 40 201 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 59 210 -53 59 210 -50 minecraft:andesite
execute if score #zs room matches 2 run fill 59 201 -54 59 201 -54 minecraft:tuff
execute if score #zs room matches 2 run fill 49 208 -60 50 208 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 209 -60 44 210 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill 46 201 -41 47 204 -41 minecraft:iron_ore
execute if score #zs room matches 2 run fill 46 209 -41 49 210 -41 minecraft:coal_ore
execute if score #zs room matches 2 run fill 42 205 -41 47 207 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill 45 207 -41 48 207 -41 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 48 203 -41 50 206 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 48 201 -59 48 201 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -57 45 201 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -56 47 201 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -55 46 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -48 55 201 -46 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 -46 56 201 -44 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -45 54 201 -45 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -44 47 201 -44 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -44 55 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 47 201 -43 47 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 48 201 -42 48 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 -42 54 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 41 201 -59 41 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 41 202 -59 41 202 -58 minecraft:tuff
execute if score #zs room matches 2 run fill 47 201 -59 47 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 47 202 -59 47 202 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -58 45 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 202 -58 45 202 -58 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -57 46 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 46 202 -57 46 202 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 -45 55 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 55 202 -45 55 202 -45 minecraft:tuff
execute if score #zs room matches 2 run fill 48 201 -44 54 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 48 202 -44 54 202 -44 minecraft:tuff
execute if score #zs room matches 2 run fill 48 201 -43 49 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 48 202 -43 49 202 -43 minecraft:tuff
execute if score #zs room matches 2 run fill 53 201 -43 54 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 53 202 -43 54 202 -43 minecraft:tuff
execute if score #zs room matches 2 run fill 49 201 -42 53 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 49 202 -42 53 202 -42 minecraft:tuff
execute if score #zs room matches 2 run fill 42 201 -59 46 202 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 42 203 -59 46 203 -59 minecraft:tuff
execute if score #zs room matches 2 run fill 46 201 -58 46 202 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 46 203 -58 46 203 -58 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 -43 52 202 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 50 203 -43 52 203 -43 minecraft:tuff
execute if score #zs room matches 2 run fill 50 186 -60 59 199 -55 minecraft:deepslate
execute if score #zs room matches 3 run fill 51 186 -59 58 186 -56 minecraft:deepslate
execute if score #zs room matches 3 run fill 51 187 -59 58 188 -56 minecraft:lava
execute if score #zs room matches 3 run fill 51 189 -59 58 201 -56 minecraft:air
execute if score #zs room matches 3 positioned 47 201 -55 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 58 201 -52 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 3 positioned 55 201 -55 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned 49 203 -44 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 49 201 -47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 56 201 -50 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 45 201 -43 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 41 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 41 203 -44 minecraft:wall_torch[facing=east]
return 4
