# 체력바의 아래 줄(mboss/bars → bars): 북 다섯. 남은 북 x 1000 - 지금 북에서 깎인 양
scoreboard players set #buSubCol bu 2
scoreboard players set #buSubMax bu 5000
scoreboard players set #buSub bu 5
scoreboard players operation #buSub bu -= #dk rdm
scoreboard players operation #buSub bu *= #c1000 rdm
scoreboard players operation #buSub bu -= #dp rdm
