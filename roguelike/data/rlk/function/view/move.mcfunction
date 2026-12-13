# 입력(WASD·점프·달리기) → 아바타 이동 (@s = 플레이어). 방향 기준 = 카메라가 보는 쪽
# 닷지로 이동하는 동안은 건드리지 않음
scoreboard players set #inAct view 0
# 조준선을 봐야 하는 상태(#lk = 1)면 걷는 방향으로 몸을 돌리지 않는다
scoreboard players set #lk view 0
execute if score @s vAimT matches 1.. run scoreboard players set #lk view 1
execute if score @s buT matches 1.. run scoreboard players set #lk view 1
execute if score @s nvA matches 1.. run scoreboard players set #lk view 1
execute if score @s clAuto matches 1 run scoreboard players set #lk view 1
execute if score @s arSk matches 1.. run scoreboard players set #lk view 1
# 원소폭발의 이어지는 연타
execute if score @s javQ matches 1.. run scoreboard players set #lk view 1
execute if score @s skBurst matches 1.. run scoreboard players set #lk view 1
execute if score @s clBurst matches 1.. run scoreboard players set #lk view 1
execute if score @s rnQ matches 1.. run scoreboard players set #lk view 1
execute if score @s nfPT matches 1.. run scoreboard players set #lk view 1
execute if score @s nfQ matches 1.. run scoreboard players set #lk view 1
# 평타를 휘두르는 동안(swHold, player/swing/tick)은 걷는 방향으로 몸을 돌리지 않는다(조준선 쪽을 보고 휘두르며 걷는다)
execute if score @s swHold matches 1 run scoreboard players set #lk view 1
scoreboard players set #sprNow view 0
# round Y: 달리기 가속(아래 「달리기 배율」, view/sprint_ramp). 바로 앞 틱에 달리기 배율을 쓰지 않았으면(#spRk view 0: 멈춤 · 걷기 · 휘두르기 ·
# 닷지 · 이동 잠금) 지금 배율 #spR view 를 전투 중 배율로 되돌린다 — 다음 달리기는 거기서부터 다시 빨라진다
execute unless score #spRk view matches 1 run scoreboard players operation #spR view = #viewSprint tmp
scoreboard players set #spRk view 0
execute if score @s pmMoveLock matches 1 run return run function rlk:view/stop_h
execute if score @s dashMoveT matches 1.. run return 0
# 짧은 피격 이동 중에는 걷기 속도로 넉백을 덮어쓰지 않는다.
execute if entity @e[tag=rlk_plkb,limit=1] run return run function rlk:view/stop_h
# 원소폭발 시전 중 · 나비아 조준 중 · 로노바 쓰러짐 중에는 옆으로 움직이지 않는다(떨어지는 건 그대로)
execute if score @s nvA matches 1.. run return run function rlk:view/stop_h
execute if score @s buT matches 1.. run return run function rlk:view/stop_h
execute if score @s rnDie matches 1.. run return run function rlk:view/stop_h
# 부활 직후의 입력 상태는 죽기 전의 것일 수 있다 → 키를 하나라도 누르거나 떼서 상태가 달라질 때까지 무시
execute if score #inStale view matches 1 run function rlk:view/input_check
execute if score #inStale view matches 1 run return 0
scoreboard players set #f view 0
scoreboard players set #s view 0
execute if predicate rlk:in_f run scoreboard players add #f view 1
execute if predicate rlk:in_b run scoreboard players remove #f view 1
execute if predicate rlk:in_l run scoreboard players add #s view 1
execute if predicate rlk:in_r run scoreboard players remove #s view 1
# 점프: 땅에 서 있을 때만. 평타를 휘두르는 동안(swHold)은 뛰지 않는다. 평타 사이 간격에서 뛰면 다음 평타는 1타부터(player/swing/jump)
scoreboard players set #vJmp view 0
execute unless score @s swHold matches 1 if predicate rlk:in_jump as @e[tag=rlk_av,limit=1] if data entity @s {OnGround:1b} run scoreboard players set #vJmp view 1
# 점프 세기 = 아바타 자신의 jump_strength 속성(기본 0.42, 중간보스 저중력 rlk:mb_lowg 이면 × 1.19)
execute if score #vJmp view matches 1 as @e[tag=rlk_av,limit=1] store result entity @s Motion[1] double 0.000001 run attribute @s minecraft:jump_strength get 1000000
execute if score #vJmp view matches 1 run function rlk:player/swing/jump
# 입력이 없으면 그대로 둔다(마찰로 멈춤, 넉백도 그대로 받음)
execute if score #f view matches 0 if score #s view matches 0 run return 0
# 방향 표식을 아바타에서 1칸 떨어진 곳에: 표식 위치 - 아바타 위치 = 단위 방향 벡터
execute if score #f view matches 1 if score #s view matches 0 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~0 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches 1 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-45 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches 0 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-90 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches -1 if score #s view matches 1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~-135 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches -1 if score #s view matches 0 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~180 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches -1 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~135 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches 0 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~90 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
execute if score #f view matches 1 if score #s view matches -1 at @e[tag=rlk_av,limit=1] rotated as @s rotated ~45 0 positioned ^ ^ ^1 run tp @e[tag=rlk_vmk,limit=1] ~ ~ ~
# 걷는 방향으로 몸 돌리기(조준선을 봐야 하는 상태가 아니면)
execute if score #lk view matches 0 run function rlk:view/turn
# round Z (레인 ZE): 아바타의 자리는 그 자리에 잠깐 세운 표식으로 읽는다(rlk:util/pos_at — 아바타의 NBT 전체를 두 번 읽지 않게)
data remove storage rlk:pos p
execute at @e[tag=rlk_av,limit=1] summon minecraft:marker run function rlk:util/pos_at
execute store result score #ax view run data get storage rlk:pos p[0] 1000
execute store result score #az view run data get storage rlk:pos p[2] 1000
execute store result score #mx view run data get entity @e[tag=rlk_vmk,limit=1] Pos[0] 1000
execute store result score #mz view run data get entity @e[tag=rlk_vmk,limit=1] Pos[2] 1000
scoreboard players operation #mx view -= #ax view
scoreboard players operation #mz view -= #az view
# 닷지 방향용: 지금 누르고 있는 이동 방향(단위 벡터 × 1000)
scoreboard players set #inAct view 1
scoreboard players operation #inx view = #mx view
scoreboard players operation #inz view = #mz view
# 달리기 시야 효과. 휘두르는 동안에도 그대로 두어 휘두를 때마다 시야가 출렁이지 않게 한다
scoreboard players set #sprNow view 0
execute if score #f view matches 1 if predicate rlk:in_sprint run scoreboard players set #sprNow view 1
# 속도(칸/틱 × 10000) = #viewWalk × 이동 속도% (달리기 ×1.3, 전투 밖 달리기 ×2, 휘두르는 동안은 달리기 배율 없음)
scoreboard players operation #sp view = #viewWalk tmp
scoreboard players operation #sp view *= @s moveSpeed
scoreboard players operation #sp view /= #100 tmp
# 달리기 배율: 전투 중 #viewSprint(130 = ×1.3), 전투 밖 #viewSprintOoc(200 = 걷기의 ×2; 사용자 11-16 ×3 → 11-30 「어색해 … 수치를 좀
# 줄여보자」 ×2). 전투 중 = 방 전투(#active room 1 · #combat room = 구역 번호; 나루카미 · 중간 · 챕터 · 특수 보스도 이 흐름) 또는 보스
# 엔진(#mbLive mb 1) — lvup/pick_sub 와 같은 판정. round Y: 배율은 한 틱에 바뀌지 않는다 — 지금 배율 #spR 이 틱마다 #viewSprintAcc(%p)씩
# 목표 #spM 으로 다가간다(view/sprint_ramp): 전투 밖 달리기는 ×1.4 로 시작해 7틱째에 ×2.0, 달리다 전투가 시작되면 같은 빠르기로 ×1.3 까지
# 줄어든다. 전투 중에 시작한 달리기는 첫 틱부터 ×1.3 그대로(시작값 = 목표)
scoreboard players operation #spM view = #viewSprintOoc tmp
execute if score #active room matches 1 if score #combat room matches 1.. run scoreboard players operation #spM view = #viewSprint tmp
execute if score #mbLive mb matches 1 run scoreboard players operation #spM view = #viewSprint tmp
execute if score #f view matches 1 unless score @s swHold matches 1 if predicate rlk:in_sprint run function rlk:view/sprint_ramp
execute if score @s skDash matches 1.. run scoreboard players operation #sp view *= #skDashSpd tmp
execute if score @s skDash matches 1.. run scoreboard players operation #sp view /= #100 tmp
# 평타를 휘두르는 동안(swHold, player/swing/tick)의 처음 #swSlowT 틱(swT): 걷는 속도 × #swSlow%(75). 걷던 속도에서 바로 줄어들고(매 틱
# 속도를 새로 정함), 그 틱들이 지나면 휘두르는 중이어도 다시 걷는 속도다(달리기 배율은 휘두르기가 끝난 뒤부터). 넉백 · 떨어지기는 그대로.
execute if score @s swHold matches 1 if score @s swT <= #swSlowT tmp if score #swSlow tmp matches 0.. run scoreboard players operation #sp view *= #swSlow tmp
execute if score @s swHold matches 1 if score @s swT <= #swSlowT tmp if score #swSlow tmp matches 0.. run scoreboard players operation #sp view /= #100 tmp
scoreboard players operation #mx view *= #sp view
scoreboard players operation #mx view /= #1000 tmp
scoreboard players operation #mz view *= #sp view
scoreboard players operation #mz view /= #1000 tmp
# round X (x_brief 판정 1): 몸의 규칙을 지키는 몸(rlk_bodyr: 홍련)이 2.2칸 안이면, 걷기는 그 몸 1.4칸 안으로 들어가지 않는다(view/body_rule)
execute if entity @e[tag=rlk_bodyr,limit=1] as @e[tag=rlk_av,limit=1] at @s if entity @e[tag=rlk_bodyr,distance=..2.2] run function rlk:view/body_rule
execute store result entity @e[tag=rlk_av,limit=1] Motion[0] double 0.0001 run scoreboard players get #mx view
execute store result entity @e[tag=rlk_av,limit=1] Motion[2] double 0.0001 run scoreboard players get #mz view
