# BE 가 모자람: 빈 네모가 붉게 · 원래대로 · 붉게 · 원래대로
scoreboard players remove #hNo sk 1
execute if score #hNo sk matches 8 run data modify storage rlk:hud v.extra[5].color set value "#FEFF04"
execute if score #hNo sk matches 5 run data modify storage rlk:hud v.extra[5].color set value "#FE5C00"
execute if score #hNo sk matches 3 run data modify storage rlk:hud v.extra[5].color set value "#FEFF04"
execute if score #hNo sk matches 0 run data modify storage rlk:hud v.extra[5].color set value "#FE5C00"
execute if score #hNo sk matches 0..8 run scoreboard players set #hS sk 1
