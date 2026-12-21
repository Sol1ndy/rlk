# 맵 짓기 대기 매 틱 (@s = 플레이어, at @s; flow/tick). 다치지 않게 체력을 채우고, 칸의 청크가 읽히면 칸을 짓고 몸(F5 = 아바타)을 그 안에 두며,
# 액션바(HP 줄 대신)에 짓는 단계(골짜기 % · 경기장 · 실패). 다 지어지면 flow/hold/end.
execute if score #fieldBuilt field matches 1 run return run function rlk:flow/hold/end
execute if score #fieldPhase field matches 0 run function rlk:field/build/start
scoreboard players operation @s curHealth = @s maxHealth
execute unless score #flCage fl matches 1 in minecraft:overworld if loaded 901 260 602 run function rlk:flow/hold/cage
execute if score #flCage fl matches 1 if score @s dead matches 0 in minecraft:overworld positioned 901.5 260 602.5 unless entity @e[tag=rlk_body,distance=..2.5,limit=1] run function rlk:flow/hold/put
scoreboard players set @s hudHold 2
scoreboard players operation #flPc fl = #fieldStep field
scoreboard players operation #flPc fl *= #100 tmp
scoreboard players operation #flPc fl /= #fieldSteps field
execute if score #fieldPhase field matches 1 run title @s actionbar {nbt:"txt.prep",storage:"rlk:flow",interpret:true}
execute if score #fieldPhase field matches 2..3 run title @s actionbar {nbt:"txt.prep2",storage:"rlk:flow",interpret:true}
execute if score #fieldPhase field matches 4 run title @s actionbar {nbt:"txt.prepf",storage:"rlk:flow",interpret:true}
