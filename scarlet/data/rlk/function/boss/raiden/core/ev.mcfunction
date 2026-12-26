# 앞 틱에 난 타격의 결과를 #res 로 읽는다: 0 맞음 · 1 · 2 막음 · 3 퍼펙트 패링 · 4 피함 · 5 퍼펙트 닷지, -1 닿지 않음 (@s = 몸)
scoreboard players set #res rdm -1
scoreboard players add #n rdm 1
execute if score #mbHitEv mb matches 1.. run scoreboard players set #res rdm 0
execute if score #mbHitEv mb matches 1.. if score #parT tmp matches 1..2 run scoreboard players operation #res rdm = #parT tmp
# 넘어졌다가 일어나는 동안의 무적으로 지나간 타는 피한 것이 아니다(#res -1)
execute if score #mbDodgeEv mb matches 1.. unless entity @a[tag=player,scores={dashInvT=1..}] run scoreboard players set #res rdm 4
execute if score #mbDodgeOk mb matches 1.. if score #pdg tmp matches 1 run scoreboard players set #res rdm 5
execute if score #mbDodgeOk mb matches 1.. if score #parT tmp matches 3 run scoreboard players set #res rdm 3
scoreboard players set #mbHitEv mb 0
scoreboard players set #mbDodgeEv mb 0
scoreboard players set #mbDodgeOk mb 0
# 보스의 타격은 퍼펙트 닷지로만 판정을 비켜 간다. 일찍 닷지해서 사거리를 벗어난 것(13틱 안)도 피한 것으로 친다
execute if score #res rdm matches -1 run function rlk:boss/raiden/core/away
execute if score #res rdm matches 3 run return run function rlk:boss/raiden/core/note
scoreboard players set #nt rdm 0
