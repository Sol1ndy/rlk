# 다음 줄을 말한다 (@s = 플레이어, at @s; flow/ls/tick): 채팅의 한 줄과 책장을 넘기는 작은 소리 하나. 서 있던 그녀는 곧바로 플레이어를 본다(flow/cp/rest · gaze)
scoreboard players add #lsD fl 1
execute store result storage rlk:flow lc.n int 1 run scoreboard players get #lsD fl
function rlk:flow/ls/line with storage rlk:flow lc
playsound minecraft:item.book.page_turn master @s ~ ~ ~ 0.5 1
# 누르는 글이 든 줄: 트리거를 연다. 누를 때 뜨는 바닐라의 답은 flow/tick 이 꺼 둔다
execute if score #lsD fl matches 9 run scoreboard players enable @s rlkSet
