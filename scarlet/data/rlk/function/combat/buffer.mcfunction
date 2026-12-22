# 선입력한 좌클릭 (@s = 플레이어; combat/atkblock_manage 가 이번 틱의 클릭을 다 받은 뒤 매 틱). 칠 수 있게 된 첫 틱에 치고, 그 전에 시간이
# 다 되면 잊는다. 닷지 · 패링 · 사망은 기억을 지운다(player/dash_go · player/def/press · player/death/start)
execute unless score @s atkBuf matches 1.. run return 0
execute if score @s dead matches 1 run return run scoreboard players set @s atkBuf 0
execute if entity @s[tag=rlk_mb_camh] run return run scoreboard players set @s atkBuf 0
scoreboard players remove @s atkBuf 1
execute if score @s atkCD matches 1.. run return 0
execute if score @s dashMoveT matches 1.. run return 0
execute if score @s pmMoveLock matches 1 run return 0
execute unless score @s devMode matches 1 unless items entity @s weapon.mainhand *[minecraft:custom_data~{rlk_ui:{role:"attack"}}] run return 0
function rlk:combat/request
