# 3단계: 돌아가는 중 (@s = 플레이어; 매 틱). 검은 화면이 다 덮인 뒤 결과
scoreboard players set @s vBig 3
# 사망 공간에 있는 동안은 그대로 붙들어 둔다(밖에서 옮겨졌으면 아니다)
execute in minecraft:overworld positioned 120.5 195 3.5 if entity @s[distance=..2.5] run function rlk:player/death/seat
# 다 검어질 때까지 포인터는 시선을 따라간다(버튼은 꺼졌다)
scoreboard players set #ptOn tmp 0
function rlk:player/ptr/tick
function rlk:player/ptr/show
execute unless score @s hudHold matches 2.. run scoreboard players set @s hudHold 2
# 다 검어졌어도 돌아갈 자리의 청크(rlk:flow fc: flow/tick · rlk:reset 이 고정해 둠)가 아직 읽히지 않았으면 검은 화면을 붙들고 기다린다(길어야 3초)
scoreboard players set #dthWt tmp 0
execute if score @s dthT >= #dthFinT tmp if score #flFc fl matches 1 unless score @s dthT matches 72.. run function rlk:player/death/wait with storage rlk:flow fc
execute if score @s dthT >= #dthFinT tmp if score #dthWt tmp matches 0 run return run function rlk:player/death/finish
scoreboard players add @s dthT 1
