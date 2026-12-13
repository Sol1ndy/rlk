# @s = 아바타: 쓰러진 가로 자리(x · z)를 기억(player/death/pin 이 매 틱 이 자리로 되돌린다)
execute store result storage rlk:death pin.x double 0.001 run data get entity @s Pos[0] 1000
execute store result storage rlk:death pin.z double 0.001 run data get entity @s Pos[2] 1000
