# 마지막 한 칼이 닿았다(@s = 몸, p3/tick): 느린 화면이 돌고 있으면 끝내고, 하얀 화면 아래에서 빈손의 그녀가 선다
function rlk:player/def/beat/end
execute at @s run function rlk:boss/raiden/fx/snd/p3/last
scoreboard players set #ph rdm 9
scoreboard players set #at rdm 0
tag @s add rlk_mb_inv
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #pat rdm 0
scoreboard players set #hitn rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
function rlk:boss/scarlet/fx/hud/ovl {g:"white",in:0,hold:3,out:6}
function rlk:mboss/bars_off
function rlk:boss/raiden/end/aside
execute at @s run function rlk:boss/raiden/end/body
