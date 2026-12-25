# @s = 날아가는 먼지(boss/scarlet/fx/e/out: 갈 자리로 한 번에 tp 되어 teleport_duration 동안 미끄러진다). 남은 길을 느린 세계의 속도로: 남은 틱 × #btF 를
# 걸음의 길이로 적고, 다음 실제 틱에 같은 자리로 다시 보낸다(st/nudge: 클라이언트는 새 목표를 받아야 보이는 자리에서 새 길이로 다시 잰다)
execute unless score #btK cb matches 2 run return run scoreboard players operation #sU cb = @s btTp
execute if entity @s[tag=rlk_hr_fx_go] run return 0
# 다음 세계 틱에 스러지는 걸음이 오면 그 걸음의 길이만 맞춰 둔다(남은 길은 그 걸음이 이어받는다)
scoreboard players operation #sO cb = @s hrFxK
scoreboard players operation #sO cb -= #now hrFx
execute if score #sO cb matches 1 run return 0
scoreboard players operation #sO cb = @s hrFxG
execute if score #now hrFx >= @s hrFxK run scoreboard players operation #sO cb = @s hrFxK
scoreboard players operation #sO cb += @s btTp
scoreboard players operation #sO cb -= #now hrFx
execute if score #sO cb matches ..0 run return 0
scoreboard players operation #sU cb = #sO cb
scoreboard players operation #sU cb *= #btF cb
tag @s add rlk_bt_pf
