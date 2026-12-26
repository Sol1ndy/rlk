# 서 있다 (@s = 표식, at @s; flow/cp/act): 숨을 쉬고 가끔 미소를 짓는다(op_stand · op_smile 은 64틱의 고리). 3초가 지났거나 말하는 중이고(#lsT fl) 플레이어가 50도 넘게 옆에 있으면 그쪽으로 돌아선다
execute unless score #cpC fl matches 3 run function rlk:boss/scarlet/rig/c/op_stand/run
execute if score #cpC fl matches 3 run function rlk:boss/scarlet/rig/c/op_smile/run
scoreboard players add #cpI fl 1
execute if score #cpI fl matches ..59 unless score #lsT fl matches 1.. run return 0
execute if score #cpI fl matches 257 run function rlk:flow/cp/set/smile
execute if score #cpI fl matches 385.. run function rlk:flow/cp/set/stand
execute if score #cpB fl matches 1 facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 rotated as @s positioned ^ ^ ^-1 unless entity @s[distance=..0.85] run function rlk:flow/cp/set/turn
