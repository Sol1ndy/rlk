# BU 가 모자람: 빈 네모가 붉게 · 원래대로 · 붉게 · 원래대로. 찬 네모는 본디 붉으므로 그동안 희다(BE 가 깜빡일 때와 같은 모습)
scoreboard players remove #hNu sk 1
execute if score #hNu sk matches 8 run data modify storage rlk:hud v.extra[3].color set value "#FEFF04"
execute if score #hNu sk matches 8 run data modify storage rlk:hud v.extra[4].color set value "#FEFF00"
execute if score #hNu sk matches 5 run data modify storage rlk:hud v.extra[3].color set value "#FE5C00"
execute if score #hNu sk matches 5 run data modify storage rlk:hud v.extra[4].color set value "#FEFF01"
execute if score #hNu sk matches 3 run data modify storage rlk:hud v.extra[3].color set value "#FEFF04"
execute if score #hNu sk matches 3 run data modify storage rlk:hud v.extra[4].color set value "#FEFF00"
execute if score #hNu sk matches 0 run data modify storage rlk:hud v.extra[3].color set value "#FE5C00"
execute if score #hNu sk matches 0 run data modify storage rlk:hud v.extra[4].color set value "#FEFF01"
execute if score #hNu sk matches 0..8 run scoreboard players set #hS sk 1
