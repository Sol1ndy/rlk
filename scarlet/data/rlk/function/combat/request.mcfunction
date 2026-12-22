# 기본 공격 한 타를 시작한다 (@s = 플레이어; combat/on_attack 의 클릭 · combat/buffer 의 선입력). 4타 콤보: 1 · 2타 베기, 3타 한 바퀴 베기, 4타 내려찍기.
#   동작은 누른 틱에 시작하고(char/motion/attack), 판정은 칼이 앞에 닿는 틱에 들어간다: atkHit(남은 틱) → player/tick → combat/strike.
#   atkCD = 다음 타를 받기까지. 두 값은 load 의 #atkH1..4 · #atkG1..4 이고 동작의 타격 틱 · 이음 틱과 같아야 한다(리그 빌더가 확인)
scoreboard players set @s atkBuf 0
# 몸은 조준선 쪽으로, 가까운 적이 있으면 그 적 쪽으로(숄더뷰)
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/face_lock
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/lock
function rlk:player/def/beat/act
scoreboard players operation @s atkStep = @s comboStep
execute unless score @s atkStep matches 1..3 run scoreboard players set @s atkStep 0
execute if score @s atkStep matches 0 run scoreboard players operation @s atkHit = #atkH1 tmp
execute if score @s atkStep matches 0 run scoreboard players operation @s atkCD = #atkG1 tmp
execute if score @s atkStep matches 1 run scoreboard players operation @s atkHit = #atkH2 tmp
execute if score @s atkStep matches 1 run scoreboard players operation @s atkCD = #atkG2 tmp
execute if score @s atkStep matches 2 run scoreboard players operation @s atkHit = #atkH3 tmp
execute if score @s atkStep matches 2 run scoreboard players operation @s atkCD = #atkG3 tmp
execute if score @s atkStep matches 3 run scoreboard players operation @s atkHit = #atkH4 tmp
execute if score @s atkStep matches 3 run scoreboard players operation @s atkCD = #atkG4 tmp
scoreboard players operation @s comboStep = @s atkStep
scoreboard players add @s comboStep 1
execute if score @s comboStep matches 4.. run scoreboard players set @s comboStep 0
scoreboard players set @s cboIdle 0
# 서서 칠 때는 적 쪽으로 한 걸음(이동 키를 누르고 있으면 그 이동 그대로). 키를 바로 읽는다: #inAct view 는 닷지로 움직이는 동안 0 이라, 닷지 중에
# 선입력한 타가 누르고 있는 방향과 다른 쪽으로 튀어 나갔다
execute unless predicate rlk:in_f unless predicate rlk:in_b unless predicate rlk:in_l unless predicate rlk:in_r run function rlk:combat/step_in
execute at @e[tag=rlk_body,limit=1] run function rlk:combat/whoosh
function rlk:char/motion/attack
