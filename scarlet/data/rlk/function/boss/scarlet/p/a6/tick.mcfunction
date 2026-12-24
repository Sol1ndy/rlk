# A6 후방 섬보: one pattern tick (#pt hr = 1..16); events in k/<t>.
execute if score #pt hr matches 5..10 run function rlk:mboss/mv/turn {max:10}
execute if score #pt hr matches 1 at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:1}
execute if score #pt hr matches 2 at @s rotated as @s rotated ~ 0 positioned ~ ~1.2 ~ run function rlk:boss/scarlet/fx/p/afterimage {len:1}
execute if score #pt hr matches 3 run function rlk:boss/scarlet/p/a6/k/3
execute if score #pt hr matches 4 run function rlk:mboss/mv/face
execute if score #pt hr matches 12 run function rlk:boss/scarlet/fx/hud/line {id:12}
execute if score #pt hr matches 16 run scoreboard players set #done hr 1
