# 입력(WASD·점프) → 아바타 이동 (@s = 플레이어). 방향 기준 = 카메라가 보는 쪽
# 닷지로 이동하는 동안은 건드리지 않음
scoreboard players set #inAct view 0
# 앞 틱에 걸었는지(#vWO)와 그 속도(#vOX · #vOZ view, 칸/틱 × 10000; 걷지 않았으면 0). 이번 틱의 속도와 다르면 첫 걸음을 바로 보이게 한다(view/lead)
scoreboard players operation #vWO view = #vWk view
scoreboard players operation #vOX view = #vPX view
scoreboard players operation #vOZ view = #vPZ view
scoreboard players set #vWk view 0
scoreboard players set #vPX view 0
scoreboard players set #vPZ view 0
# 조준선을 봐야 하는 상태(가드: vAimT, #lk = 1)면 걷는 방향으로 몸을 돌리지 않는다. 스킬도 vAimT 동안 고른 적을 본다(view/aim)
scoreboard players set #lk view 0
execute if score @s vAimT matches 1.. run scoreboard players set #lk view 1
execute if score @s pmMoveLock matches 1 run return run function rlk:view/stop_h
execute unless score #vDg view matches 1 if score @s dashMoveT matches 1.. run return run function rlk:view/move_dash
execute unless score #vDg view matches 1 if score #dgDr cb matches 1.. run return run function rlk:view/move_dash
# 짧은 피격 이동 중에는 걷기 속도로 넉백을 덮어쓰지 않는다.
execute if entity @e[tag=rlk_plkb,limit=1] run return run function rlk:view/stop_h
# 부활 직후의 입력 상태는 죽기 전의 것일 수 있다 → 키를 하나라도 누르거나 떼서 상태가 달라질 때까지 무시
execute if score #inStale view matches 1 run function rlk:view/input_check
execute if score #inStale view matches 1 run return 0
function rlk:view/keys
# 점프: 땅에 서 있을 때(가장자리를 막 벗어난 두 틱까지 — pmAirN 은 앞 틱의 값). 누름은 3틱 기억한다(땅에 닿기 조금 전에 눌러도 뛴다).
# 평타를 휘두르는 동안(swHold)은 뛰지 않는다. 휘두르기가 끝나고 뛰면 다음 평타는 1타부터(player/swing/jump)
scoreboard players set #vJmp view 0
execute if score #jBuf view matches 1.. run scoreboard players remove #jBuf view 1
# 빠르게 일어난 그 스페이스바로 뛰지 않게: 뗄 때까지 무시한다(player/kd/kip 의 #kdJ)
execute if score #kdJ sk matches 1 if score #kS view matches 0 run scoreboard players set #kdJ sk 0
execute if score #kS view matches 1 unless score #kdJ sk matches 1 run scoreboard players set #jBuf view 3
execute unless score @s swHold matches 1 if score #jBuf view matches 1.. as @e[tag=rlk_av,limit=1] if predicate rlk:on_ground run scoreboard players set #vJmp view 1
execute unless score @s swHold matches 1 if score #jBuf view matches 1.. if score @s pmAirN matches 1..2 run scoreboard players set #vJmp view 1
execute if score #vJmp view matches 1 run scoreboard players set #jBuf view 0
# 점프 세기 = 아바타 자신의 jump_strength 속성(기본 0.42)
execute if score #vJmp view matches 1 as @e[tag=rlk_av,limit=1] store result entity @s Motion[1] double 0.000001 run attribute @s minecraft:jump_strength get 1000000
execute if score #vJmp view matches 1 run function rlk:player/swing/jump
# 평타를 휘두르는 동안은 걷지 않는다. 휘두르는 중에 시작한 닷지(view/dash_push)는 그대로 나간다
execute if score @s swHold matches 1 unless score #vDg view matches 1 run return run function rlk:view/cut
# 이동 키가 없으면: 걷다가 뗀 틱에 서고, 그 뒤에는 그대로 둔다(넉백도 그대로 받음)
execute if score #f view matches 0 if score #s view matches 0 run return run function rlk:view/idle
# 서 있다가(앞 틱에 이동 키가 없었음: view/idle) 걷기 시작하는 틱부터: 몸이 도는 만큼 속도가 붙는다(#vGo → view/start_slow)
execute if score #vIdl view matches 1 run scoreboard players set #vGo view 1
scoreboard players set #vIdl view 0
# 벽에 막혀 제자리였어도 서 있던 것과 같다(char/motion/observe_run 의 pmStall)
execute if score @s pmStall matches 2.. run scoreboard players set #vGo view 1
execute if score #lk view matches 1 run scoreboard players set #vGo view 0
# 닷지가 시작되는 틱(view/dash_push)은 바로 제 속도
execute if score #vDg view matches 1 run scoreboard players set #vGo view 0
# 이동 방향: 아바타에서 1칸 떨어진 자리(rlk:pos d)와 그쪽의 각도(#tg view)
function rlk:view/dir
# 가는 쪽의 각도(× 0.01도)를 남긴다: 보이는 몸이 그쪽으로 돈다(char/motion/turn)
scoreboard players operation #wy view = #tg view
# 걷는 방향으로 몸 돌리기(조준선을 봐야 하는 상태가 아니면. 퍼펙트 패링 · 닷지의 동작 중에는 공격한 적을 본다)
# #tr view = 보이는 몸이 더 돌아야 하는 각도, #tnK view = 되돌아서는 동작의 종류(char/motion/turn/start): 1 반대쪽으로 걷던 중, 2 서 있던 중, 3 이미 그쪽으로 가는 중
scoreboard players set #tr view 0
scoreboard players set #tnK view 3
execute if score #lk view matches 0 unless score @s pmClip matches 11..12 run function rlk:view/turn
# 단위 방향 벡터(× 1000)와 아바타의 자리. 닷지 방향도 이것이다
function rlk:view/unit
# 속도(칸/틱 × 10000) = #viewWalk × 이동 속도%. 달리기는 없다(사용자 12-21: 「달리기 작동 안하게 할꺼야」 — 「달리기」 키는 버스트 키: player/def/input)
scoreboard players operation #sp view = #viewWalk tmp
scoreboard players operation #sp view *= @s moveSpeed
scoreboard players operation #sp view /= #100 tmp
# 막기(F 를 누르고 있는 동안)는 반 속도(#gdV %: player/def/hold). 닷지의 첫 걸음은 제 속도로 나간다
execute if score #gdV view matches ..99 unless score #vDg view matches 1 run scoreboard players operation #sp view *= #gdV view
execute if score #gdV view matches ..99 unless score #vDg view matches 1 run scoreboard players operation #sp view /= #100 tmp
execute if score #vGo view matches 1 run function rlk:view/start_slow
scoreboard players operation #mx view *= #sp view
scoreboard players operation #mx view /= #1000 tmp
scoreboard players operation #mz view *= #sp view
scoreboard players operation #mz view /= #1000 tmp
# 걷던 중에 방향이 바뀌면 속도가 한 틱에 #viewAcc 까지만 바뀐다(반대쪽이면 두 틱 만에 멈추고 두 틱 만에 제 속도). 조준선을 보며 걷는 동안은 바로 바뀐다
execute if score #lk view matches 0 if score #vWO view matches 1 if score #vGo view matches 0 unless score #vDg view matches 1 run function rlk:view/steer
# round X (x_brief 판정 1): 몸의 규칙을 지키는 몸(rlk_bodyr: 홍련)이 2.2칸 안이면, 걷기는 그 몸 1.4칸 안으로 들어가지 않는다(view/body_rule)
execute if entity @e[tag=rlk_bodyr,limit=1] as @e[tag=rlk_av,limit=1] at @s if entity @e[tag=rlk_bodyr,distance=..2.2] run function rlk:view/body_rule
# 앞 틱과 속도가 0.03칸/틱 넘게 다르거나(걷기 시작 · 방향 바꿈 · 느려짐) 뛰는 틱이면 그 첫 걸음을 이 틱에 보이게 한다(view/lead)
scoreboard players operation #lt view = #mx view
scoreboard players operation #lt view -= #vOX view
execute if score #lt view matches ..-1 run scoreboard players operation #lt view *= #neg1 tmp
scoreboard players operation #lq view = #mz view
scoreboard players operation #lq view -= #vOZ view
execute if score #lq view matches ..-1 run scoreboard players operation #lq view *= #neg1 tmp
scoreboard players operation #lt view += #lq view
# 홍련의 몸 앞에서 느려지는 것(body_rule)은 이미 걸어 둔 걸음까지 보이고 선다
execute if entity @e[tag=rlk_bodyr,limit=1] at @e[tag=rlk_av,limit=1] if entity @e[tag=rlk_bodyr,distance=..2.2] run function rlk:view/lead_near
execute if score #vJmp view matches 1 run scoreboard players set #lt view 300
scoreboard players operation #lx view = #mx view
scoreboard players operation #lz view = #mz view
execute if score #lt view matches 300.. run function rlk:view/lead
scoreboard players set #vWk view 1
scoreboard players operation #vPX view = #mx view
scoreboard players operation #vPZ view = #mz view
execute store result entity @e[tag=rlk_av,limit=1] Motion[0] double 0.0001 run scoreboard players get #mx view
execute store result entity @e[tag=rlk_av,limit=1] Motion[2] double 0.0001 run scoreboard players get #mz view
