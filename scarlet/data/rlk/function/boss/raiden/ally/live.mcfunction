# 그녀의 한 틱(@s = 표식, at 그 자리): 상태의 일을 하고, 클립의 다음 틱을 보인다
execute unless entity 524c4b4d-4852-4400-8000-000000000000 run function rlk:boss/raiden/ally/rig
scoreboard players add #alC rdm 1
function rlk:boss/raiden/ally/state
execute if score @s hrRigS matches 1 run return 0
scoreboard players add @s hrRigT 1
execute at @s run function rlk:boss/scarlet/rig/run
