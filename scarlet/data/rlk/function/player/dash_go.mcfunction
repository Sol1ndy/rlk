# 실제 닷지 (@s = 플레이어, at @s = 몸; player/dash 가 #dgMv cb 1 로 부른다 — player/dash_dir 가 방향키에 따라 1 비틀기 / 3 내딛는 걸음으로 정함): 시각 도장 + 효과 + 방향/이동.
# 무적 틱은 없다: 맞는 순간 player/def/judge 가 지금 - dgAt 로 판정(퍼펙트 #dgPW 틱 미만 · 일반 몹 #dgLW 틱 미만). 시작한 자리에
# 판정용 표식(rlk_dgo, 퍼펙트 창 동안)
function rlk:player/def/dodge_stamp
# round V: 퍼펙트 닷지의 넘는 동작이 기다리는 중이면 이 행동이 끊는다
function rlk:player/def/beat/act
# 진행 중인 평타는 취소(아직 안 들어간 타격 · 선입력 포함)하고, 다음 평타는 1타부터
scoreboard players set @s comboStep 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s dgBuf 0
scoreboard players set @s atkCD 0
# 기다리던 버스트 스킬의 명령도 버린다(나중에 누른 것이 나간다)
execute if score #rq sk matches 11..14 run scoreboard players set #rq sk 0
execute at @e[tag=rlk_body,limit=1] run function rlk:player/dodge/snd_step
execute at @e[tag=rlk_body,limit=1] run particle minecraft:cloud ~ ~0.15 ~ 0.2 0.03 0.2 0.01 3
# 현재 이동 입력 방향(없으면 시선 방향)으로 이동 시작
function rlk:player/dash_dir
# 아바타의 닷지 동작(클립 dash 제자리 비틀기 / dash_l 내딛는 걸음)
function rlk:char/motion/dash
