# 고리가 한 칸 돌아 걸린다(@s = 몸): 다음 북이 맨 위에 온다. 부품의 회전은 이 틱에 0 으로 돌아가고 모델이 그 그림으로 바뀐다. 도는 동안 맞은 만큼 이 틱에 찢어진다
execute if score #dk rdm matches 5.. run return 0
scoreboard players set #dst rdm 0
execute at @s rotated as @s rotated ~ 0 positioned ^0 ^4.09 ^-0.9 run function rlk:boss/raiden/fx/snd/p2/notch
function rlk:boss/raiden/rig2/model/drum/s0
execute if score #dk rdm matches 1 run function rlk:boss/raiden/rig2/model/drums/n1
execute if score #dk rdm matches 2 run function rlk:boss/raiden/rig2/model/drums/n2
execute if score #dk rdm matches 3 run function rlk:boss/raiden/rig2/model/drums/n3
execute if score #dk rdm matches 4 run function rlk:boss/raiden/rig2/model/drums/n4
function rlk:boss/raiden/drum/torn
