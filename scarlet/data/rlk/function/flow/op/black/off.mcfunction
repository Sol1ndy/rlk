# 검은 화면의 일을 그만둔다 (실행자 없음; flow/op/cut · flow/door/stand): 덮개를 걷고 움직임을 돌려준다
scoreboard players set #opP fl 0
execute as @a[tag=player] run function rlk:char/motion/control/unlock
scoreboard players set @a[tag=player] hudHold 0
function rlk:boss/scarlet/fx/hud/clear
