# (매크로 n; @s = 플레이어, at @s) 수업 n. 이미 익혔거나 표의 줄이 비었으면 그 자리의 다음 수업으로. 빠르게 일어나기(9)의 줄은 넘어졌을 때 띄운다(flow/ls/watch)
$scoreboard players set #lsN fl $(n)
scoreboard players set #lsC fl 0
scoreboard players set #lsT fl 0
$execute if score #lsD fl matches $(n).. run return run function rlk:flow/ls/next
$execute unless data storage rlk:flow ls[$(n)].l run return run function rlk:flow/ls/next
$data modify storage rlk:flow lc set from storage rlk:flow ls[$(n)]
execute unless score #lsN fl matches 9 run function rlk:flow/ls/say with storage rlk:flow lc
