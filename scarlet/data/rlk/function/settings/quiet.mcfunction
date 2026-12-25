# (실행자 없음; rlk:tick 의 한 줄, #setQ tmp 1.. 일 때만) 설정을 띄우거나 누른 지 60초가 지나면 명령의 답을 다시 켠다
scoreboard players remove #setQ tmp 1
execute if score #setQ tmp matches 0 if score #setWas tmp matches 1 run gamerule send_command_feedback true
