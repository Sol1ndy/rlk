# 구역 건설 (levelup5_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 40 -21 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 40 -22 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 59 -22 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 2 run fill -39 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -26 200 46 -22 200 47 minecraft:gravel
execute if score #zs room matches 2 run fill -26 200 55 -22 200 56 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 206 46 -40 208 51 minecraft:iron_ore
execute if score #zs room matches 2 run fill -40 209 47 -40 209 52 minecraft:tuff
execute if score #zs room matches 2 run fill -40 207 43 -40 209 44 minecraft:coal_ore
execute if score #zs room matches 2 run fill -21 205 46 -21 208 50 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 51 -21 210 51 minecraft:andesite
execute if score #zs room matches 2 run fill -21 206 41 -21 209 45 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 205 40 -21 208 40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -21 208 41 -21 210 45 minecraft:coal_ore
execute if score #zs room matches 2 run fill -37 210 40 -35 210 40 minecraft:copper_ore
execute if score #zs room matches 2 run fill -24 205 40 -24 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill -33 208 40 -33 208 40 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 40 -21 203 40 minecraft:coal_ore
execute if score #zs room matches 2 run fill -27 206 40 -26 206 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -29 207 40 -24 209 40 minecraft:tuff
execute if score #zs room matches 2 run fill -37 205 59 -33 206 59 minecraft:deepslate
execute if score #zs room matches 2 run fill -26 201 59 -22 204 59 minecraft:deepslate
execute if score #zs room matches 2 run fill -24 204 59 -22 205 59 minecraft:coal_ore
execute if score #zs room matches 2 run fill -36 204 59 -35 206 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 2 run fill -39 201 41 -37 201 41 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 42 -37 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 46 -35 201 46 minecraft:tuff
execute if score #zs room matches 2 run fill -35 201 47 -35 201 48 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 48 -36 201 48 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 49 -37 201 49 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 42 -38 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 42 -38 202 42 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 43 -38 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 202 43 -38 202 45 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 46 -37 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 202 46 -37 202 46 minecraft:tuff
execute if score #zs room matches 2 run fill -36 201 47 -36 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -36 202 47 -36 202 47 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 48 -37 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 202 48 -37 202 48 minecraft:tuff
execute if score #zs room matches 2 run fill -39 201 43 -39 202 47 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -39 203 43 -39 203 47 minecraft:tuff
execute if score #zs room matches 2 run fill -38 201 46 -38 202 47 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -38 203 46 -38 203 47 minecraft:tuff
execute if score #zs room matches 2 run fill -37 201 47 -37 202 47 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -37 203 47 -37 203 47 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 57 -31 206 57 minecraft:deepslate
execute if score #zs room matches 2 run fill -33 207 57 -31 207 57 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 58 -34 206 58 minecraft:deepslate
execute if score #zs room matches 2 run fill -34 207 58 -34 207 58 minecraft:tuff
execute if score #zs room matches 2 run fill -34 201 57 -34 206 57 minecraft:stone
execute if score #zs room matches 2 run fill -34 207 57 -34 207 57 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 57 -30 206 58 minecraft:stone
execute if score #zs room matches 2 run fill -30 207 57 -30 207 58 minecraft:tuff
execute if score #zs room matches 2 run fill -33 201 58 -31 206 58 minecraft:stone
execute if score #zs room matches 2 run fill -33 207 58 -31 207 58 minecraft:tuff
execute if score #zs room matches 2 run fill -25 186 47 -21 199 59 minecraft:deepslate
execute if score #zs room matches 3 run fill -24 186 48 -22 186 58 minecraft:deepslate
execute if score #zs room matches 3 run fill -24 187 48 -22 188 58 minecraft:lava
execute if score #zs room matches 3 run fill -24 189 48 -22 201 58 minecraft:air
execute if score #zs room matches 3 positioned -37 201 50 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned -36 203 47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -25 201 57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -28 201 44 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -37 201 57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock -39 203 51 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -39 205 42 minecraft:wall_torch[facing=east]
return 4
