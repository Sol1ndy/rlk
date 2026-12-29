# @s = 플레이어, at @s. 받은 F(패링 입력): 지금 틱을 찍고 가드 자세. 진행 중인 평타는 끊는다(닷지와 같게)
# 패링의 쿨타임: 이 F 뒤로 #parGap 틱(10 = 0.5초, 모든 난이도: diff/apply) 동안 누른 F 는 받지 않는다. 받지 않은 F 는 쿨타임을 늘리지 않고, 끝나기 바로 앞에 누른 것만 끝나는 틱에 받는다(player/def/early). 막으면 어느 단계든 #parChain 틱 뒤부터
# 다시 받으므로(player/def/par_use) 이어 오는 타를 하나하나 눌러 막을 수 있고, 마구 누른 F 는 쿨타임마다 하나만 들어간다
# 이 길이의 뜻: 앞의 F 가 다음 타를 막아 주지 못하면(#parW1 틱이 지났으면) 그 타가 닿기 전에 쿨타임이 끝난다(#parGap <= #parW1, 모든 난이도). 퍼펙트로 막으면 세계가 5틱 멈추므로(player/def/beat/p/clock) 다음 타까지는 언제나 쿨타임보다 길다
# 그대로 맞고 나서 늦게 누른 F(맞은 지 #parLate 틱 안의 첫 F)도 #parChain 틱이다: 놓친 타에 뒤늦게 누른 것이 다음 타를 막지 못하게 하지 않는다
scoreboard players operation #parL cb = #now cb
scoreboard players operation #parL cb -= #htAt cb
execute if score @s parAt >= #htAt cb run scoreboard players set #parL cb 1000
# 헛누른 F 가 잇달은 수(#parN cb): 앞의 F 가 아무것도 막지 못했고 #parNear 틱 안에 또 눌렀으면 하나 는다. 앞의 F 가 막았거나 쉬었다 눌렀으면 0 이다. 늦게 누른 F 는 헛누름으로 세지 않는다(-1: 그다음 F 가 0 이다)
scoreboard players operation #t tmp = #now cb
scoreboard players operation #t tmp -= @s parAt
scoreboard players add #parN cb 1
execute if score @s parHit >= @s parAt run scoreboard players set #parN cb 0
execute if score #t tmp > #parNear tmp run scoreboard players set #parN cb 0
execute if score #t tmp > #parNear tmp run scoreboard players set #parX cb 0
execute if score #parL cb <= #parLate tmp run scoreboard players set #parN cb -1
# 둘 잇달아 헛누른 뒤에 이어 누른 F, 그리고 앞의 F 의 쿨타임 안에 둘 넘게 더 두드리다(#parX cb) 들어온 F: 막은 수로 해냈는지를 가리는 곳에서만 1단계로만 막는다(#parM cb 1: player/def/strict). 다른 데서는 쿨타임뿐이다
scoreboard players set #parM cb 0
execute if score #parN cb matches 2.. if score #mbOn mb matches 1 run function rlk:player/def/strict
execute if score #parX cb matches 2.. if score #mbOn mb matches 1 run function rlk:player/def/strict
scoreboard players set #parX cb 0
scoreboard players set #parB cb 0
scoreboard players operation @s parAt = #now cb
scoreboard players operation @s parLk = #now cb
execute if score #parL cb > #parLate tmp run scoreboard players operation @s parLk += #parGap tmp
execute if score #parL cb <= #parLate tmp run scoreboard players operation @s parLk += #parChain tmp
function rlk:player/def/beat/act
scoreboard players set @s comboStep 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s atkCD 0
# 막는 동안은 느리게 걷는다(player/def/slow)
scoreboard players set #gdA view 1
function rlk:player/def/guard
