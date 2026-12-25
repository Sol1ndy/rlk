# player/dodge/body(몸의 규칙): 그 몸 앞에서 멈춤 — 이번 틱은 움직이지 않고(속도 0) 남은 이동 틱을 1로(이 틱 끝에 0)
scoreboard players set #dgSp tmp 0
scoreboard players set @s dashMoveT 1
scoreboard players set #dgDr cb 0
