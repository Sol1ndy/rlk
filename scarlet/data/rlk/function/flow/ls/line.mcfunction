# (매크로 n; @s = 플레이어) 표의 줄 n(flow/ls/table)을 채팅에, 그 줄을 읽을 틱을 #lsT 에
$tellraw @s [{text:"홍련",color:"#E9B872",font:"minecraft:default"},{text:": ",color:"#EDEEF0"},{nbt:"ls[$(n)].t",storage:"rlk:flow",interpret:true,color:"#EDEEF0"}]
$execute store result score #lsT fl run data get storage rlk:flow ls[$(n)].w
