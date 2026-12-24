# 기억해 둔 클릭의 이동 키를 그 틱의 끝에 다시 적는다 (@s = 플레이어; combat/buffer). 같은 틱에 키를 막 뗐으면 클릭할 때 누르고 있던 키를 그대로 둔다
function rlk:view/keys
# 새로 누른 키가 있을 때만(view/cut 과 같은 줄)
scoreboard players set #abK tmp 0
execute unless score #f view matches 0 unless score #f view = @s atkBF run scoreboard players set #abK tmp 1
execute unless score #s view matches 0 unless score #s view = @s atkBS run scoreboard players set #abK tmp 1
execute if score #abK tmp matches 0 run return 0
scoreboard players operation @s atkBF = #f view
scoreboard players operation @s atkBS = #s view
