# F 에 맞바꾸기만 걸려 있거나 아직 모를 때 (player/key/run): 눌려 있는지는 운영체제의 되풀이로만 안다. 누른 뒤 11틱(패링의 창)과, 되풀이가 이어지는 동안(4틱까지 비어도)을 누르고 있는 것으로 본다.
# 되풀이가 둘은 와야 누르고 있는 것이 확실하다(#kH): 한 번 누른 F 로는 막기도 느린 걸음도 없다
scoreboard players set #kF view 0
execute if score #kFt view matches ..10 run scoreboard players set #kF view 1
execute if score #kRn view matches 1.. if score #kWt view matches ..4 run scoreboard players set #kF view 1
scoreboard players set #kH view 0
execute if score #kRn view matches 2.. if score #kWt view matches ..4 run scoreboard players set #kH view 1
# 다음 틱에도 볼 것이 있는가
scoreboard players set #kOn view 1
execute if score #kSn view matches 0 if score #kFt view matches 12.. if score #kWt view matches 6.. if score #kQ view matches 0 run scoreboard players set #kOn view 0
