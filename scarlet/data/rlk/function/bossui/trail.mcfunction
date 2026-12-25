# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# (@s = 보스) 잃은 체력의 끝(@s buTrail, 네모 수): 맞은 뒤 12틱 동안 그대로 있다가 틱마다 3개씩 줄어든다(플레이어의 HUD 와 같다). #t = 지금의 끝
execute unless score @s buTrail matches 0.. run scoreboard players operation @s buTrail = #n bu
execute unless score @s buLast matches 0.. run scoreboard players operation @s buLast = #n bu
execute if score #n bu < @s buLast run scoreboard players set @s buT 12
scoreboard players operation @s buLast = #n bu
execute if score @s buT matches 1.. run scoreboard players remove @s buT 1
execute unless score @s buT matches 1.. if score @s buTrail > #n bu run scoreboard players remove @s buTrail 3
execute if score @s buTrail < #n bu run scoreboard players operation @s buTrail = #n bu
scoreboard players operation #t bu = @s buTrail
