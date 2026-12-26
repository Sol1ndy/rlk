# 패턴을 끊는다(@s = 몸): 오지 않을 타격의 판정과 표식, 효과를 이 틱에 치운다
function rlk:boss/raiden/core/pat/off
kill @e[type=minecraft:marker,tag=rlk_rd_p]
kill @e[tag=rlk_rd_tr]
function rlk:boss/raiden/fx/clear
function rlk:player/def/fx/g/clear_w
function rlk:boss/raiden/core/ev0
scoreboard players set #res rdm -1
function rlk:mboss/mv/stop
