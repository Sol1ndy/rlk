# 앞서 있을 때의 느린 걸음 (@s = 표식, at 이번 틱의 자리에서 볼 쪽; flow/cp/walk): 네 틱에 세 틱의 걸음. 발이 닿는 틱은 되풀이하지 않는다(소리가 두 번 난다)
function rlk:flow/cp/step
scoreboard players add #cpJ fl 1
execute if score #cpJ fl matches ..3 run return 0
execute unless score @s hrRigT matches 1..5 unless score @s hrRigT matches 7..11 unless score @s hrRigT matches 13.. run return 0
scoreboard players set #cpJ fl 0
scoreboard players remove @s hrRigT 1
