# 건너뛴 다음 틱, 시간표의 줄보다 먼저 (@s = 보스의 몸): 그녀의 클립을 장면의 시계에 맞춘다(이 틱의 rig/tick 이 1 을 더해 #sq 의 자세를 보인다).
scoreboard players set #sq_skd hr 99
scoreboard players operation @s hrRigT = #sq hr
scoreboard players remove @s hrRigT 1
