# 오버 드라이브를 조용히 치운다 (@s = 플레이어; player/sk/od/off · respawn, player/death/start). 시전의 붉은 몸빛이 아직 남았으면(26틱 안) 함께 거둔다
scoreboard players set #od sk 0
scoreboard players set #odA sk 0
function rlk:char/motion/tint/off
