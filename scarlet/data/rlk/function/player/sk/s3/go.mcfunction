# 실드 브레이커 (@s = 플레이어; player/sk/begin): 뒤로 공중제비를 돌며 발로 아래에서 위로 쓸어 찬다. 타격 13틱. 7틱에 우클릭을 아직 누르고 있으면
# 듀얼 브레이커로 갈라진다(player/sk/s3/hold)
scoreboard players set #clip sk 19
scoreboard players set #out sk 27
scoreboard players set #saE sk 16
scoreboard players set @s vAimT 13
function rlk:char/motion/go/sk3
