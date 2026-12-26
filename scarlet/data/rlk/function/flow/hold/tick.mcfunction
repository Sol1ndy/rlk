# 맵 짓기 대기 매 틱 (@s = 플레이어, at @s; flow/tick). 다치지 않게 체력을 채우고, 칸의 청크가 읽히면 칸을 짓고 몸(F5 = 아바타)을 그 안에 두며,
# 액션바(HP 줄 대신)에 진행 숫자 하나(「37%」). 다 지어지면 flow/hold/end.
execute if score #fieldBuilt field matches 1 if data storage rlk:mboss built_rd_plane run return run function rlk:flow/hold/end
# 골짜기와 홍련의 경기장은 섰다: 일심정토까지(한 번에 하나씩 짓는다. 지어지던 것이 끊겼으면 다시)
execute if score #fieldBuilt field matches 1 run function rlk:flow/arena/plane
execute if score #fieldPhase field matches 0 run function rlk:field/build/start
# 짓기가 실패로 끝났으면(#fieldPhase 4: 경기장의 청크가 거듭 읽히지 않음) 5초 뒤 스스로 처음부터 다시 짓는다
execute unless score #fieldPhase field matches 4 run scoreboard players set #flFa fl 0
execute if score #fieldPhase field matches 4 run scoreboard players add #flFa fl 1
execute if score #flFa fl matches 100.. run function rlk:field/build/start
scoreboard players operation @s curHealth = @s maxHealth
execute unless score #flCage fl matches 1 in minecraft:overworld if loaded 901 260 602 run function rlk:flow/hold/cage
execute if score #flCage fl matches 1 if score @s dead matches 0 in minecraft:overworld positioned 901.5 260 602.5 unless entity @e[tag=rlk_body,distance=..2.5,limit=1] run function rlk:flow/hold/put
scoreboard players set @s hudHold 2
# #flPc = 짓기 전체의 %: 골짜기의 걸음(#fieldStep / #fieldSteps) + 경기장 작업의 조각 40개(#mbArBuild mb = 남은 조각; mboss/arena/hr_field/build) + 일심정토의 조각 34개
# (아직 없을 때만).
# flow/text 의 prep 이 있으면 숫자 앞에 붙는다
scoreboard players operation #flPc fl = #fieldStep field
execute if score #fieldArena field matches 1.. run scoreboard players add #flPc fl 40
execute if score #fieldBuilt field matches 1 run scoreboard players add #flPc fl 34
execute if score #fieldArena field matches 1.. run scoreboard players operation #flPc fl -= #mbArBuild mb
scoreboard players operation #flPn fl = #fieldSteps field
scoreboard players add #flPn fl 40
execute unless data storage rlk:mboss built_rd_plane run scoreboard players add #flPn fl 34
scoreboard players operation #flPc fl *= #100 tmp
scoreboard players operation #flPc fl /= #flPn fl
# (작업이 끊겨 다시 하는 틱에도 100 은 보이지 않게, 실패하면 다시 지을 때까지 0)
execute if score #flPc fl matches 100.. run scoreboard players set #flPc fl 99
execute if score #fieldPhase field matches 4 run scoreboard players set #flPc fl 0
title @s actionbar {text:"",font:"minecraft:default",extra:[{nbt:"txt.prep",storage:"rlk:flow",interpret:true},{score:{name:"#flPc",objective:"fl"},color:"white"},{text:"%",color:"white"}]}
