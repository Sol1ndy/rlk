execute if entity @s[tag=rlk_mb_dying] run return 0
# @s = 몹, at @s
# 클릭 실드 유지: 몹으로 가는 클릭을 바닐라 타격 대신 실드가 받음(빨간 플래시는 실제 데미지 때만)
function rlk:mob/shield_ensure
# round V: 박자가 세계를 멈춘 틱(#btHold cb)에는 경직 · 균형치 타이머가 흐르지 않는다
execute if score @s stunT matches 1.. unless score #btHold cb matches 1 run scoreboard players remove @s stunT 1
execute if score @s stunT matches 0 run function rlk:mob/unstun
# 베타 스킬의 넉다운(mob/kd)
execute if score @s kdT matches 1.. unless score #btHold cb matches 1 run function rlk:mob/kd/tick
# 균형치: 회복 · 그로기 시간(레지스트리 보스는 전투가 멈추면 멈춤)
execute if score @s balT matches 1.. unless score #btHold cb matches 1 run function rlk:bal/tick
# 체력/최대체력 (스코어 mhpC / mhpM)
execute unless score @s mhpM matches 1.. run function rlk:mob/hp_init
# 바닐라 피해 감지(바닐라 체력은 1024 고정)
execute store result score #vh tmp run data get entity @s Health 100
execute if score #vh tmp matches 1..102399 run function rlk:mob/vanilla_hit
scoreboard players operation #h tmp = @s mhpC
scoreboard players operation #mh tmp = @s mhpM
execute if score #mh tmp matches ..0 run scoreboard players set #mh tmp 1
# 전경 바 폭 = Health/maxHealth × 1.6. round Z (레인 ZE): 폭 · 숫자가 바뀐 틱에만 디스플레이에 쓴다(마지막에 쓴 값 = 몹의 hbW / hbH / hbM;
# 예전에는 매 틱 전경 바의 NBT 전체를 다시 읽고 썼고 숫자 매크로를 매 틱 불렀다). mob/hb_spawn 이 새 바를 만들 때 세 값을 지운다
scoreboard players operation #w tmp = #h tmp
scoreboard players operation #w tmp *= #hb80 tmp
scoreboard players operation #w tmp /= #mh tmp
execute if score #w tmp matches ..0 run scoreboard players set #w tmp 0
execute unless score @s hbW = #w tmp run function rlk:mob/hb_w
# 숫자 (H/maxH)
scoreboard players set #hbD tmp 0
execute unless score @s hbH = #h tmp run scoreboard players set #hbD tmp 1
execute unless score @s hbM = #mh tmp run scoreboard players set #hbD tmp 1
execute if score #hbD tmp matches 1 run function rlk:mob/hb_txt
