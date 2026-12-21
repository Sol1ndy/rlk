# 클리어 화면까지 남은 틱(flow/on_clear 가 80: 처치 제목 72틱 뒤). 다 되면 플레이어의 큰 제목이 빌 때 flow/clear/show
execute if score #flCl fl matches 2.. run return run scoreboard players remove #flCl fl 1
execute as @a[tag=player,limit=1] unless score @s vBig matches 1.. at @s run function rlk:flow/clear/show
