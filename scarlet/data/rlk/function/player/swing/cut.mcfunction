# 스킬이 휘두르기를 끊는다 (@s = 플레이어).
# 그때 남은 평타 간격(atkCD)을 swCut 에 적으면 player/swing/tick 이 그 간격이 끝날 때까지 잡지 않는다. 다음 평타 입력은 지금처럼 그 간격 뒤.
execute if score @s atkCD matches 1.. run scoreboard players operation @s swCut = @s atkCD
