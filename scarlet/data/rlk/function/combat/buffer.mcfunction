# 선입력한 좌클릭 (@s = 플레이어; combat/atkblock_manage 가 이번 틱의 클릭을 다 받은 뒤 매 틱). 칠 수 있게 된 첫 틱에 치고, 그 전에 시간이
# 다 되면 잊는다. 닷지 · 패링 · 사망은 기억을 지운다(player/dash_go · player/def/press · player/death/start)
execute unless score @s atkBuf matches 1.. run return 0
# 클릭한 틱: 같은 순간에 누른 이동 키는 클릭보다 늦게 온다(view/cut). 이제 와 있으면 누른 순간의 키로 다시 적는다
# 다음 틱까지 세어 준다(바로 나가는 타와 같다: view/cut 의 pmTick 0 · 1). 그 뒤 타가 나가기 전에 떼어도 그쪽으로 나간다
scoreboard players operation #abN tmp = #atkBufT tmp
scoreboard players operation #abN tmp -= @s atkBuf
execute if score #abN tmp matches 0..1 run function rlk:combat/key_late
execute if score @s dead matches 1 run return run scoreboard players set @s atkBuf 0
execute if entity @s[tag=rlk_mb_camh] run return run scoreboard players set @s atkBuf 0
scoreboard players remove @s atkBuf 1
execute if score @s atkCD matches 1.. run return 0
execute if score @s dashMoveT matches 1.. run return 0
execute if score @s pmMoveLock matches 1 run return 0
function rlk:combat/request
