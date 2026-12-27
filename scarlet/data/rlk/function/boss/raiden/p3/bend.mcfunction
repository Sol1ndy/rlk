# 펴진 손바닥에 스킬이 들어왔다(@s = 몸): 손목이 꺾이고 팔이 원판째 돌아간다
scoreboard players set #cgt rdm 0
execute at @s run function rlk:player/sk/fx/cancel
execute at @s rotated as @s rotated ~ 0 positioned ^1.4 ^2.03 ^1.21 run function rlk:boss/raiden/fx/snd/p3/bend
execute at @s rotated as @s rotated ~ 0 positioned ^1.4 ^2.03 ^1.21 run function rlk:boss/raiden/fx/p/burst {r:9}
function rlk:boss/raiden/p3/opn/catch
