# 설정을 묻는 중 (@s = 플레이어, at @s; flow/op/tick, 이야기 1): 선 자리에서 30틱 뒤 흰 방(스킨)이 저절로 열리고, 나온 뒤 난이도의 줄이 채팅에 뜬다. 다 고르면 장면 a 로
# 흰 방에 있는 동안(들어가고 나오는 때까지)은 쉰다
execute if score @s dthP matches 1.. run return run scoreboard players set #opT fl 0
scoreboard players add #opT fl 1
execute unless score #opSk opt matches 1 run return run function rlk:flow/op/ask_skin
execute unless score #opLv opt matches 1 run return run function rlk:flow/op/ask_lv
# 방에서 나온 하얀 화면이 걷힌 뒤에
execute if score @s vBig matches 1.. run return 0
function rlk:flow/op/ask_shut
