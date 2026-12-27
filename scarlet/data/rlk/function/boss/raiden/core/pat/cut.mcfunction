# 하던 것을 이 자리에서 끊는다(@s = 몸). 끊기는 길은 모두 여기를 지난다: 오지 않을 타격의 판정과 표식, 날아가던 것, 순간이동, 효과를 이 틱에 치운다. 하던 것이 없어도 된다
function rlk:boss/raiden/core/pat/off
function rlk:boss/raiden/proj/clear
function rlk:boss/raiden/core/blink/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
kill @e[tag=rlk_rd_tr]
function rlk:boss/raiden/fx/clear
execute if score #ph rdm matches 6..9 run function rlk:boss/raiden/p3/cut
function rlk:player/def/fx/g/clear_w
function rlk:boss/raiden/core/ev0
scoreboard players set #res rdm -1
scoreboard players set #tu rdm 0
function rlk:mboss/mv/stop
