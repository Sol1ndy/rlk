# 걷던 중의 방향 전환 (@s = 플레이어; view/move): 앞 틱의 속도(#vOX · #vOZ)에서 새 속도(#mx · #mz)로 한 틱에 #viewAcc(칸/틱 × 10000)까지만 바꾼다.
# 되돌아서면 .108 → 0 → −.108 → 제 속도로 네 틱, 옆으로 꺾으면 세 틱 동안 둥글게 돈다. 닷지 · 평타 · 가드는 이것을 기다리지 않는다
# 되돌아섬(새 방향이 앞 속도의 뒤쪽)이면 그 동작의 종류를 남긴다(char/motion/turn/start)
scoreboard players operation #lt view = #mx view
scoreboard players operation #lt view *= #vOX view
scoreboard players operation #lq view = #mz view
scoreboard players operation #lq view *= #vOZ view
scoreboard players operation #lt view += #lq view
execute if score #lt view matches ..-1 run scoreboard players set #tnK view 1
# 속도 차이의 크기 = 큰 축 + 작은 축 × 3/8
scoreboard players operation #lx view = #mx view
scoreboard players operation #lx view -= #vOX view
scoreboard players operation #lz view = #mz view
scoreboard players operation #lz view -= #vOZ view
scoreboard players operation #lt view = #lx view
execute if score #lt view matches ..-1 run scoreboard players operation #lt view *= #neg1 tmp
scoreboard players operation #lq view = #lz view
execute if score #lq view matches ..-1 run scoreboard players operation #lq view *= #neg1 tmp
execute if score #lt view < #lq view run scoreboard players operation #lt view >< #lq view
scoreboard players set #lw view 3
scoreboard players operation #lq view *= #lw view
scoreboard players set #lw view 8
scoreboard players operation #lq view /= #lw view
scoreboard players operation #lt view += #lq view
execute if score #lt view <= #viewAcc tmp run return 0
scoreboard players operation #lx view *= #viewAcc tmp
scoreboard players operation #lx view /= #lt view
scoreboard players operation #lz view *= #viewAcc tmp
scoreboard players operation #lz view /= #lt view
scoreboard players operation #mx view = #vOX view
scoreboard players operation #mx view += #lx view
scoreboard players operation #mz view = #vOZ view
scoreboard players operation #mz view += #lz view
# 두 방향의 속도가 딱 0 을 지나는 틱에도 0.003칸은 새 쪽으로 간다: 몸만 돌고 자리가 그대로인 틱에는 회전만 나가 그 뒤의 걸음이 내내 한 틱 늦게 보인다(view/lead)
execute if score #mx view matches -29..29 if score #mz view matches -29..29 run function rlk:view/steer_min
