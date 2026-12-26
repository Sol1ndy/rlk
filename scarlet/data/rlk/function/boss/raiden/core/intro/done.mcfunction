# 등장이 끝났다: 1페이즈(@s = 몸). 여러 번 불러도 한 번만 한다
execute unless score #ph rdm matches 0 run return 0
scoreboard players set #ph rdm 1
function rlk:mboss/intro_end
function rlk:mboss/bars_on
function rlk:boss/raiden/core/floor
scoreboard players set #rec rdm 20
scoreboard players set #stg rdm 0
scoreboard players set #mv rdm -1
function rlk:mboss/music/set {ph:1}
