# 플레이어의 넉다운 (@s = 플레이어; player/hit_in 의 강한 타격 · player/kd/force): 뒤로 넘어진다 → 누워 있음(player/kd/tick) → 스페이스바 = 빠르게, 5초 뒤 = 천천히
# 일어난다. 이미 넘어져 있거나, 쓰러졌거나, 연출 중이면 하지 않는다
execute if score #kd sk matches 1.. run return 0
execute if score @s dead matches 1 run return 0
execute if score @s dthP matches 1.. run return 0
execute if score @s curHealth matches ..0 run return 0
execute if entity @s[tag=rlk_mb_camh] run return 0
# 하던 것을 모두 멈춘다: 스킬 · 평타 · 닷지 · 패링의 창 · 기억한 입력 · 밀려나던 몸 · 조준
function rlk:player/sk/stop
function rlk:player/def/beat/act
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s atkCD 0
scoreboard players set @s comboStep 0
scoreboard players set @s dgBuf 0
scoreboard players set @s dashMoveT 0
scoreboard players set @s parAt -1000000
scoreboard players set @s dgAt -1000000
scoreboard players set @s vAimT 0
scoreboard players set #lk view 0
tag @e[tag=rlk_lock] remove rlk_lock
kill @e[tag=rlk_plkb]
# 때린 쪽(표식 rlk_plkb_source 는 밀리는 쪽을 본다)을 보고 뒤로 넘어진다. 표식이 없으면 보던 쪽 그대로
execute if entity @e[tag=rlk_plkb_source,limit=1] as @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_plkb_source,limit=1] rotated ~180 0 run rotate @s ~ 0
function rlk:char/motion/go/kd_fall
function rlk:char/motion/control/lock
# 뒤로 2.2칸(8틱)
scoreboard players set #spV sk -275
scoreboard players set #spN sk 8
function rlk:player/sk/step
scoreboard players set #kd sk 1
scoreboard players set #kdT sk 0
# 넘어지는 동안과 스페이스바로 일어날 수 있는 첫 틱(16)까지는 다시 맞지 않는다: 누르고 있으면 누운 채로 맞는 틱이 없다
scoreboard players set @s dashInvT 17
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/kd_hit
