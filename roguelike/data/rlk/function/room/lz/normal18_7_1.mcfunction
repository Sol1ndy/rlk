# 구역 건설 (normal18_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 40 -41 214 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 41 -42 214 58 minecraft:air
execute if score #zs room matches 3 run fill -59 213 41 -42 213 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -45 204 41 -42 204 44 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -47 204 45 -46 204 47 minecraft:gravel
execute if score #zs room matches 5 run fill -59 204 50 -55 204 51 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 212 50 -60 212 50 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 207 46 -60 208 49 minecraft:tuff
execute if score #zs room matches 5 run fill -60 209 55 -60 210 57 minecraft:iron_ore
execute if score #zs room matches 5 run fill -41 211 50 -41 212 53 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 203 48 -41 206 52 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 203 50 -41 203 50 minecraft:tuff
execute if score #zs room matches 5 run fill -41 205 45 -41 206 47 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -41 210 45 -41 212 49 minecraft:iron_ore
execute if score #zs room matches 5 run fill -51 207 40 -48 209 40 minecraft:iron_ore
execute if score #zs room matches 5 run fill -57 210 40 -57 210 40 minecraft:copper_ore
execute if score #zs room matches 5 run fill -55 210 40 -55 210 40 minecraft:deepslate
execute if score #zs room matches 5 run fill -53 209 40 -51 210 40 minecraft:andesite
execute if score #zs room matches 5 run fill -57 210 40 -56 210 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -54 211 40 -50 211 40 minecraft:coal_ore
execute if score #zs room matches 5 run fill -49 207 59 -49 208 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -48 207 59 -48 207 59 minecraft:copper_ore
execute if score #zs room matches 5 run fill -51 203 59 -50 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -53 212 59 -48 213 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -59 201 41 -58 203 42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 204 41 -58 204 42 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 41 -42 203 42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 204 41 -42 204 42 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 43 -59 203 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 204 43 -59 204 58 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 43 -42 203 54 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -48 204 43 -42 204 54 minecraft:tuff
execute if score #zs room matches 7 run fill -49 201 45 -49 203 54 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill -49 204 45 -49 204 54 minecraft:tuff
execute if score #zs room matches 9 run fill -58 201 46 -58 203 58 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -58 204 46 -58 204 58 minecraft:tuff
execute if score #zs room matches 11 run fill -54 201 46 -50 203 54 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -54 204 46 -50 204 54 minecraft:tuff
execute if score #zs room matches 11 run fill -57 201 47 -55 203 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -57 204 47 -55 204 58 minecraft:tuff
execute if score #zs room matches 11 run fill -46 201 55 -42 203 55 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -46 204 55 -42 204 55 minecraft:tuff
execute if score #zs room matches 11 run fill -57 201 41 -51 204 42 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -57 205 41 -51 205 42 minecraft:tuff
execute if score #zs room matches 11 run fill -58 201 43 -57 204 45 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -58 205 43 -57 205 45 minecraft:tuff
execute if score #zs room matches 11 run fill -54 201 43 -51 204 45 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -54 205 43 -51 205 45 minecraft:tuff
execute if score #zs room matches 11 run fill -56 201 45 -55 204 46 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -56 205 45 -55 205 46 minecraft:tuff
execute if score #zs room matches 11 run fill -50 201 45 -50 204 45 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -50 205 45 -50 205 45 minecraft:tuff
execute if score #zs room matches 11 run fill -57 201 46 -57 204 46 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -57 205 46 -57 205 46 minecraft:tuff
execute if score #zs room matches 11 run fill -54 201 55 -47 204 55 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -54 205 55 -47 205 55 minecraft:tuff
execute if score #zs room matches 11 run fill -54 201 56 -54 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -54 205 56 -54 205 58 minecraft:tuff
execute if score #zs room matches 11 run fill -46 201 56 -42 204 56 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -46 205 56 -42 205 56 minecraft:tuff
execute if score #zs room matches 11 run fill -42 201 57 -42 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -42 205 57 -42 205 58 minecraft:tuff
execute if score #zs room matches 11 run fill -53 201 56 -47 205 56 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -53 206 56 -47 206 56 minecraft:tuff
execute if score #zs room matches 11 run fill -53 201 57 -52 205 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -53 206 57 -52 206 58 minecraft:tuff
execute if score #zs room matches 11 run fill -46 201 57 -43 205 57 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -46 206 57 -43 206 57 minecraft:tuff
execute if score #zs room matches 11 run fill -44 201 58 -43 205 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -44 206 58 -43 206 58 minecraft:tuff
execute if score #zs room matches 11 run fill -51 201 57 -47 206 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -51 207 57 -47 207 58 minecraft:tuff
execute if score #zs room matches 11 run fill -46 201 58 -45 206 58 minecraft:cobbled_deepslate
execute if score #zs room matches 11 run fill -46 207 58 -45 207 58 minecraft:tuff
execute if score #zs room matches 11 run fill -50 201 43 -49 210 44 minecraft:stone
execute if score #zs room matches 11 run fill -50 211 43 -49 211 44 minecraft:tuff
execute if score #zs room matches 11 run fill -56 201 44 -55 211 44 minecraft:deepslate
execute if score #zs room matches 11 run fill -56 212 44 -55 212 44 minecraft:tuff
execute if score #zs room matches 11 run fill -56 201 43 -55 211 43 minecraft:stone
execute if score #zs room matches 11 run fill -56 212 43 -55 212 43 minecraft:tuff
execute if score #zs room matches 11 positioned -59 205 53 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 11 positioned -47 206 55 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned -52 206 55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned -43 205 45 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned -51 206 41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 run setblock -42 207 44 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock -53 208 41 minecraft:wall_torch[facing=south]
return 12
