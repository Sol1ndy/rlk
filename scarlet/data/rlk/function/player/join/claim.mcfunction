# 'player' 태그가 아무에게도 없고 접속한 사람이 한 명뿐이면 그 사람에게 (@s = 플레이어)
tag @s add player
function rlk:player/reset_one
execute at @s run function rlk:flow/on_join
