# 글을 누를 때마다 뜨는 바닐라의 답(「… 값을 설정함」)을 끈다. 60초 뒤 settings/quiet 이 되돌린다: 늘 꺼 두면 손으로 친 명령의 답(/data get …)도 보이지 않는다.
# #setWas tmp = 끄기 전의 값(손으로 꺼 둔 세계는 그대로 꺼져 있다)
execute unless score #setQ tmp matches 1.. store result score #setWas tmp run gamerule send_command_feedback
gamerule send_command_feedback false
scoreboard players set #setQ tmp 1200
