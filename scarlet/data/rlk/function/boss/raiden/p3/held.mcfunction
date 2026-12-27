# 칼이 붙잡혔다(@s = 플레이어): 휘두르던 동작이 그대로 멎고, 손이 놓을 때까지 평타는 나가지 않는다. F · Shift · 스킬은 이것을 푼다(저마다 atkCD 와 동작을 새로 쓴다)
scoreboard players set @s atkBuf 0
scoreboard players set @s atkHit 0
scoreboard players set @s comboStep 0
scoreboard players set @s atkCD 18
function rlk:char/motion/arc/end
execute if score @s pmClip matches 1..4 run function rlk:boss/raiden/p3/held_pose
