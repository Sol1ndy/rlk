# 듀얼 브레이커 (@s = 플레이어; player/sk/s3/hold): 정신집중 뒤 공중제비 차기 두 번. 타격 21 · 37틱. 둘 다 맞은 적은 넉다운
scoreboard players set #hd sk 0
# 갈라지는 순간이 새 단계의 시작이다: 나갈 쪽을 다시 정한다(player/sk/begin 과 같은 줄). 차기를 시작한 뒤 이동 키를 바꾸었으면 그쪽으로
execute unless entity @s[tag=rlk_body] unless entity @s[tag=rlk_shw] if entity @e[tag=rlk_av,limit=1] run function rlk:combat/face
scoreboard players set #st sk 1
scoreboard players set #t sk 0
scoreboard players set #clip sk 20
scoreboard players set #out sk 54
scoreboard players set #saE sk 40
scoreboard players set @s vAimT 37
function rlk:char/motion/go/sk3c
function rlk:char/motion/control/lock
