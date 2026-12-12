# 구역 건설 (levelup1_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 -30 16 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -22 0 210 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -28 0 210 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 209 -40 0 209 -36 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 208 -31 19 210 -31 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 201 -28 19 202 -24 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 209 -30 19 210 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -34 19 201 -31 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 202 -40 6 204 -40 minecraft:iron_ore
execute if score #zs room matches 2 run fill 4 202 -40 9 205 -40 minecraft:coal_ore
execute if score #zs room matches 2 run fill 15 201 -40 15 201 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 204 -40 18 206 -40 minecraft:deepslate
execute if score #zs room matches 2 run fill 7 201 -21 10 201 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 1 206 -21 5 206 -21 minecraft:coal_ore
execute if score #zs room matches 2 run fill 1 204 -21 1 205 -21 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -39 1 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -39 8 201 -39 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -39 14 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -38 8 201 -36 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 -38 11 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -38 15 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -37 5 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -37 7 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -37 10 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -37 16 201 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -36 6 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -36 9 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -36 13 201 -35 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -39 6 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -39 6 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -38 1 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -38 1 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -38 7 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -38 7 202 -38 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -37 6 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 -37 6 202 -37 minecraft:tuff
execute if score #zs room matches 2 positioned 7 201 -24 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 10 202 -37 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 2 positioned 13 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 4 201 -22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 1 203 -22 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 14 204 -39 minecraft:wall_torch[facing=south]
return 3
