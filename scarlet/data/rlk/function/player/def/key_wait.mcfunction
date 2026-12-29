# 되풀이인지 바로 가릴 수 없던 닷지 키 (@s = 플레이어, at @s; player/def/input, #dkW 1 이상): 두 틱 안에 또 오지 않으면(오면 key_re 가 지운다) 새로 누른 것이었다
scoreboard players remove #dkW cb 1
execute if score #dkW cb matches 1.. run return 0
scoreboard players set #dkS cb 0
# 그 키가 온 틱의 재사용 대기(#dkC)가 선입력의 창보다 길었으면 닷지가 되지 않을 것이었다. 되풀이일 수도 있던 것(첫 되풀이에서 손을 뗌)이면 둔탁한 소리도 내지 않는다
execute if score #dkC cb > #dgBufIn tmp if score #dkQ cb matches 1 run return 0
execute if score #dkC cb > #dgBufIn tmp run return run function rlk:player/def/key_no
# 그 키는 두 틱 전에 왔다: 앞의 닷지(player/dash, #dkL)와 앞의 시도(#dgTry cb)에서 지난 틱을 그때로 본다
scoreboard players set #dkL cb 2
scoreboard players add #dgTry cb 2
function rlk:player/def/key_dodge
scoreboard players remove #dgTry cb 2
scoreboard players set #dkL cb 0
