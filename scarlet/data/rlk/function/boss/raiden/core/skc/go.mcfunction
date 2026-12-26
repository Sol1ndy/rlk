# 이 틱에 스킬에 맞았다(@s = 몸): 도는 패턴을 끊고 비틀거린다. 넉다운시키는 스킬이면 넘어진다. 빈틈 중이면 빈틈이 그대로 간다
scoreboard players operation #t5 rdm = #skd rdm
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
execute unless score #ph rdm matches 1 run return 0
execute if score #kd rdm matches 1.. run return run function rlk:boss/raiden/core/kd/again
execute if score #t5 rdm matches 2.. run return run function rlk:boss/raiden/core/kd/start
execute if score #t5 rdm matches 1 unless score #kdRe rdm matches 1.. run return run function rlk:boss/raiden/core/kd/start
execute if score #opn rdm matches 1.. run return 0
execute if score #id sk matches 8 if score #pat rdm matches 0 if score #stg rdm matches 11..14 run return run function rlk:boss/raiden/core/skc/more
# 쉬던 중이라도 끊는다: 막 사라지려던 참이거나 앞 패턴의 번개가 아직 달리고 있으면 그것도 여기서 끝난다
execute if score #pat rdm matches 1.. at @s run function rlk:player/sk/fx/cancel
function rlk:boss/raiden/core/pat/cut
scoreboard players set #nx rdm 0
scoreboard players set #mv rdm -1
execute if score #rec rdm matches ..21 run scoreboard players set #rec rdm 22
scoreboard players set #stg rdm 14
scoreboard players set #ok rdm 27
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig/play/stagger
