# (매크로 k; @s = 플레이어, at @s) 흐름 글 txt.<k>: 채팅 줄(c) · 큰 제목(t) · 아랫줄(s) 가운데 있는 것. 제목이나 아랫줄이 있으면 제목 줄은 90틱
# 동안 흐름의 것(vBig: 조준점 · 전투 덮개가 쉼; ttlT 는 flow/text_tick 이 줄임. 여기서도 90 으로: 앞의 글이 끝나는 틱에 뜨면 아랫줄이 한 틱
# 만에 지워지던 것). 글이 왔다는 작은 소리도 여기(클리어는 flow/clear/show 의 소리가 있다)
execute unless data storage rlk:flow pk{k:"clear"} run playsound minecraft:block.note_block.chime master @s ~ ~ ~ 0.5 1.2
data remove storage rlk:flow pk
$execute if data storage rlk:flow txt.$(k).c run tellraw @s {nbt:"txt.$(k).c",storage:"rlk:flow",interpret:true}
$execute unless data storage rlk:flow txt.$(k).t unless data storage rlk:flow txt.$(k).s run return 0
title @s times 5 70 15
$title @s subtitle {nbt:"txt.$(k).s",storage:"rlk:flow",interpret:true}
$title @s title {nbt:"txt.$(k).t",storage:"rlk:flow",interpret:true}
scoreboard players set @s vBig 90
scoreboard players set #flTx fl 90
scoreboard players set @s ttlT 90
