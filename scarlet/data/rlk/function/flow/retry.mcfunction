# 다시 하기 (@s = 플레이어가 /trigger flRetry set 1 | 2 를 부름: 1 = 다시 도전 · 2 = 처음부터; 홍련을 이기면 열린다: flow/clear/show). 다시 쓸 수 있게
# 트리거를 또 연다. 화면에 버튼은 없다(넣으려면 flow/text 의 clear 에 click_event 가 든 채팅 줄).
# 홍련전 · 사망 연출 중에는 듣지 않는다. 다시 도전은 경기장 입구가 열린 뒤(단계 5 ~ 7)에만.
scoreboard players operation #flR fl = @s flRetry
scoreboard players set @s flRetry 0
scoreboard players enable @s flRetry
execute if score #spOn mb matches 1 run return 0
execute if score #mbLive mb matches 1 run return 0
execute if score #spWait mb matches 1 run return 0
execute if score @s dead matches 1 run return 0
execute if score #flR fl matches 1 if score #flSt fl matches 5..7 if score #flSy fl matches 9 run return run function rlk:flow/arena/back
execute if score #flR fl matches 2 run function rlk:reset
