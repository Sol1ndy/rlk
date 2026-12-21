# 클리어 화면의 버튼 (@s = 플레이어, flRetry 1 = 다시 도전 · 2 = 처음부터). 버튼은 다시 쓸 수 있게 트리거를 다시 연다.
# 홍련전 · 사망 연출 중에는 듣지 않는다. 다시 도전은 경기장 입구가 열린 뒤(단계 5 ~ 7)에만.
scoreboard players operation #flR fl = @s flRetry
scoreboard players set @s flRetry 0
scoreboard players enable @s flRetry
execute if score #spOn mb matches 1 run return 0
execute if score #mbLive mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
execute if score @s dead matches 1 run return 0
execute if score #flR fl matches 1 if score #flSt fl matches 5..7 run return run function rlk:flow/arena/back
execute if score #flR fl matches 2 run function rlk:flow/restart
