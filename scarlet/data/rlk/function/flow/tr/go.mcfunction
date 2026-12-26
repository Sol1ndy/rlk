# 베기 시작한다 (@s = 차례가 온 적, at @s; flow/tr/turn): 타격 시계 flTk 를 1 로. 다음 차례는 #flBt 틱 뒤
scoreboard players set @s flTk 1
scoreboard players operation #flChT fl = #flBt fl
function rlk:flow/tr/tell
