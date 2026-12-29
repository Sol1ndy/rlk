# player/def/judge 의 나머지(무적 · 닷지 · 패링 중 하나라도 창 안일 때). 문맥 #hc* 는 부른 쪽(judge)이 끝에 지운다(player/def/end)
# 1. 닷지가 아닌 무적(dashInvT: 넘어질 때 · 일어날 때): 닷지로 못 피하는 공격은 무시
execute if score #hcND tmp matches 0 if score @s dashInvT matches 1.. run return run function rlk:player/def/inv
# 2. 퍼펙트 닷지(모든 적)
execute if score #hcND tmp matches 0 if score #jd tmp matches 0.. if score #jd tmp < #dgPW tmp run return run function rlk:player/def/pd
# 3. 패링: 쓸 수 있는 F 인가
scoreboard players set #jpv tmp 0
execute if score @s parHit < @s parAt run scoreboard players set #jpv tmp 1
execute if score @s parHit = #now cb run scoreboard players set #jpv tmp 1
execute if score #hcNP tmp matches 1 run scoreboard players set #jpv tmp 0
execute if score #jp tmp matches ..-1 run scoreboard players set #jpv tmp 0
# 퍼펙트의 창. 연타하던 F 면 #parC 틱 좁거나(2) 없다(99: player/def/press)
scoreboard players operation #jw tmp = #parW3 tmp
scoreboard players operation #jw tmp -= #parC cb
execute if score #jpv tmp matches 1 if score #jp tmp < #jw tmp run return run function rlk:player/def/par3
# 3-1. 박자(퍼펙트 패링의 멈춤 · 퍼펙트 닷지의 느린 화면) 동안은 맞지 않는다(닷지 불가 공격도; 퍼펙트로 받아낸 것은 위에서 이미 답함)
execute if score #btInv cb matches 1 run return run function rlk:player/def/beat/inv
# 4. 넓은 닷지: 일반 몹(#dgLooseC 1 이면 정예까지)
execute if score #hcND tmp matches 0 if score #hcC tmp <= #dgLooseC tmp if score #jd tmp matches 0.. if score #jd tmp < #dgLW tmp run return run function rlk:player/def/loose
# 5. 2단계 · 1단계 패링. 연타하던 F 에는 2단계가 없다
execute if score #jpv tmp matches 1 if score #parC cb matches 0 if score #jp tmp < #parW2 tmp run return run function rlk:player/def/par2
execute if score #jpv tmp matches 1 if score #jp tmp < #parW1 tmp run return run function rlk:player/def/par1
