# 싸움 뒤의 문 앞 (실행자 없음; flow/tick, 이야기 8): 화면이 걷히고(24틱) 1초쯤 소용돌이가 그대로 돌다가 걷힌다
scoreboard players add #opT fl 1
execute if score #opT fl matches 44.. run function rlk:flow/door/open
