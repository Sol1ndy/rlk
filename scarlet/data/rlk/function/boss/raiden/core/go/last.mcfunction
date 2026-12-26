# 타격 앞 마지막으로 발을 떼는 틱(@s = 몸), 겨눔을 잠그기 전: 2.2칸보다 멀면 다가선다
function rlk:boss/raiden/core/dist
execute if score #d rdm matches ..199 run return run function rlk:boss/raiden/core/go/back
execute if score #d rdm matches 221.. run function rlk:boss/raiden/core/go/in_go
execute if score #left rdm matches 2.. run scoreboard players remove #left rdm 1
