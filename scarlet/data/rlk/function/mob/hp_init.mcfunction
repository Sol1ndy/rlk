# 체력 스코어가 없는 몹의 첫 준비 (@s = 몹): 체력(mhp0 = mhpM = mhpC) = 지금의 바닐라 최대 체력. scarlet/ 팩에는 몹 레벨이 없다
execute unless score @s mhp0 matches 1.. store result score @s mhp0 run attribute @s minecraft:max_health base get
execute unless score @s mhp0 matches 1.. run scoreboard players set @s mhp0 1
scoreboard players operation @s mhpM = @s mhp0
scoreboard players operation @s mhpC = @s mhp0
function rlk:mob/vhp_pin
