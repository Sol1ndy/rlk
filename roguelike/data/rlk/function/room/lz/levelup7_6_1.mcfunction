# 구역 건설 (levelup7_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 53 200 50 56 200 53 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 49 200 48 53 200 51 minecraft:deepslate
execute if score #zs room matches 2 run fill 45 200 45 49 200 46 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 205 42 40 205 47 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 41 40 201 42 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 201 43 40 203 47 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 208 40 59 210 42 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 209 50 59 210 54 minecraft:deepslate
execute if score #zs room matches 2 run fill 59 205 53 59 206 54 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 202 50 59 203 52 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 59 207 42 59 207 42 minecraft:iron_ore
execute if score #zs room matches 2 run fill 44 202 40 44 205 40 minecraft:deepslate
execute if score #zs room matches 2 run fill 51 205 40 56 206 40 minecraft:iron_ore
execute if score #zs room matches 2 run fill 48 206 40 50 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 58 206 59 58 208 59 minecraft:iron_ore
execute if score #zs room matches 2 run fill 58 210 59 59 210 59 minecraft:tuff
execute if score #zs room matches 2 run fill 45 208 59 47 208 59 minecraft:iron_ore
execute if score #zs room matches 2 run fill 46 202 59 50 202 59 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 55 201 41 57 201 42 minecraft:tuff
execute if score #zs room matches 2 run fill 53 201 42 54 201 43 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 42 58 201 43 minecraft:tuff
execute if score #zs room matches 2 run fill 52 201 43 52 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill 53 201 44 53 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 45 51 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 45 54 201 45 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 46 57 201 46 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 47 58 201 53 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 54 57 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 55 58 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 55 201 43 57 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 55 202 43 57 202 45 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 44 54 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 54 202 44 54 202 44 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 44 58 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 58 202 44 58 202 46 minecraft:tuff
execute if score #zs room matches 2 run fill 58 201 54 58 201 54 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 58 202 54 58 202 54 minecraft:tuff
execute if score #zs room matches 2 positioned 55 201 56 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 51 201 52 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 56 202 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 57 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 54 203 58 minecraft:wall_torch[facing=north]
return 3
