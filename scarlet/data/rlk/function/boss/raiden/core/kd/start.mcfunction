# 넉다운(@s = 몸): 아바타 반대쪽으로 날아가 등으로 떨어진다. #kd = 다시 설 때까지 남은 틱(94)
execute if score #pat rdm matches 1.. at @s run function rlk:player/sk/fx/cancel
function rlk:boss/raiden/core/pat/cut
scoreboard players set #opn rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #kda rdm 0
scoreboard players set #kd rdm 95
function rlk:boss/raiden/core/kd/throw
execute at @s positioned ~ 201 ~ run function rlk:player/sk/fx/down
