# 구역 건설 (normal19_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 -18 -26 200 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -32 200 -17 -30 200 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 208 -4 -40 210 -4 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -40 205 -16 -40 206 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -14 -40 210 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -40 207 -2 -40 210 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 -9 -40 210 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -21 204 -20 -21 207 -17 minecraft:copper_ore
execute if score #zs room matches 2 run fill -21 205 -17 -21 207 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 206 -8 -21 208 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -34 201 -20 -34 203 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -40 206 -20 -39 206 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -24 204 -20 -24 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -39 205 -20 -35 207 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -34 208 -20 -29 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 207 -1 -27 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -30 210 -1 -25 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -34 204 -1 -29 205 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -35 203 -1 -33 203 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -39 202 -1 -37 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -40 204 -1 -37 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -32 201 -5 -27 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -32 201 -4 -31 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 -4 -22 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 -3 -31 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 -3 -22 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -28 201 -2 -26 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -4 -27 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -30 202 -4 -27 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -26 201 -3 -26 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -26 202 -3 -26 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -30 201 -2 -29 207 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill -30 208 -2 -29 208 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -31 201 -2 -31 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -31 208 -2 -31 208 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -40 186 -11 -35 199 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 186 -10 -36 186 -2 minecraft:deepslate
execute if score #zs room matches 3 run fill -39 187 -10 -36 188 -2 minecraft:lava
execute if score #zs room matches 3 run fill -39 189 -10 -36 201 -2 minecraft:air
execute if score #zs room matches 3 positioned -35 201 -10 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 3 positioned -36 201 -13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -27 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock -36 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -22 204 -4 minecraft:wall_torch[facing=west]
return 4
