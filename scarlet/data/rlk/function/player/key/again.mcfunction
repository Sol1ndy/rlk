# 눌린 채로 보이지만 새로 누른 F 다 (player/key/swap). #kFe 1 = 떼는 것을 보지 못한 채 새로 누른 것으로 보았다(떼면 0: player/key/run) · #kFl 그때 앞의 F 에서 지난 틱
scoreboard players set #kRp view 0
scoreboard players set #kFe view 1
scoreboard players operation #kFl view = #kFt view
