# 우클릭만으로 막 나간 스킬을 숫자로 고른 스킬로 바꾼다 (@s = 플레이어; player/sk/in/run)
scoreboard players operation #id sk = #q sk
scoreboard players set #q sk 0
scoreboard players set #st sk 0
scoreboard players set #imp sk 0
function rlk:player/sk/begin
