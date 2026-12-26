# 북과 갑주의 높이를 셈대로 보인다(@s = 몸): 맨 위의 북(#dst), 나머지 북과 가라앉은 높이(#dk)
execute if score #dst rdm matches 0 run function rlk:boss/raiden/rig2/model/drum/s0
execute if score #dst rdm matches 1 run function rlk:boss/raiden/rig2/model/drum/s1
execute if score #dst rdm matches 2 run function rlk:boss/raiden/rig2/model/drum/s2
execute if score #dst rdm matches 3 run function rlk:boss/raiden/rig2/model/drum/s3
execute if score #dst rdm matches 4 run function rlk:boss/raiden/rig2/model/drum/s4
execute if score #dst rdm matches 5 run function rlk:boss/raiden/rig2/model/drum/rim
execute if score #dk rdm matches 0 run function rlk:boss/raiden/rig2/model/drums/n0
execute if score #dk rdm matches 0 run function rlk:boss/raiden/rig2/sink/0
execute if score #dk rdm matches 1 run function rlk:boss/raiden/rig2/model/drums/n1
execute if score #dk rdm matches 1 run function rlk:boss/raiden/rig2/sink/1
execute if score #dk rdm matches 2 run function rlk:boss/raiden/rig2/model/drums/n2
execute if score #dk rdm matches 2 run function rlk:boss/raiden/rig2/sink/2
execute if score #dk rdm matches 3 run function rlk:boss/raiden/rig2/model/drums/n3
execute if score #dk rdm matches 3 run function rlk:boss/raiden/rig2/sink/3
execute if score #dk rdm matches 4.. run function rlk:boss/raiden/rig2/model/drums/n4
execute if score #dk rdm matches 4.. run function rlk:boss/raiden/rig2/sink/4
