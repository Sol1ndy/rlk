# 3페이즈의 싸움이 시작된다(@s = 몸). 갑주가 벗겨진 틱(out/bare)과 시험이 부른다: 다섯 손이 하나씩 자루에서 떨어진다
execute unless score #ph rdm matches 5 run return 0
scoreboard players set #ph rdm 6
scoreboard players set #hnd rdm 0
scoreboard players set #rnd rdm 0
scoreboard players set #rok rdm 0
scoreboard players set #hng rdm 0
scoreboard players set #hdn rdm 0
scoreboard players set #hdl rdm 0
scoreboard players set #fvn rdm 0
scoreboard players set #fvo rdm 0
scoreboard players set #fvw rdm 0
scoreboard players set #cgt rdm 0
scoreboard players set #own rdm 0
scoreboard players set #rfx rdm 0
scoreboard players set #rfz rdm 0
scoreboard players set #stx rdm 0
scoreboard players set #stz rdm 0
scoreboard players set #gr3 rdm 0
scoreboard players set #sq rdm 0
scoreboard players set #ow rdm 0
scoreboard players set #last rdm 0
scoreboard players set #lf rdm 0
scoreboard players set #fs rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #pat rdm 0
scoreboard players set #pt rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #tu rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #skd rdm 0
scoreboard players set #hitn rdm 0
scoreboard players set #kd rdm 0
scoreboard players set #kdm rdm 0
scoreboard players set #kdRe rdm 0
scoreboard players set #kda rdm 0
scoreboard players set #due rdm 0
scoreboard players set #fly rdm 0
# 플레이어의 체력은 가득 찬 채로 시작한다(에너지는 그대로)
execute as @a[tag=player,scores={dead=0}] run scoreboard players operation @s curHealth = @s maxHealth
# 체력은 60 %, 균형의 줄이 돌아온다
function rlk:boss/raiden/core/floor
scoreboard players operation @s mhpC = #floor rdm
scoreboard players set @s balMax 20
scoreboard players set @s bal 20
scoreboard players set @s balT 0
scoreboard players set @s balF 0
scoreboard players set #mbBalOff mb 0
tag @s remove rlk_mb_inv
tag @s remove rlk_bal_hid
tag @s remove rlk_bal_pend
tag @s add rlk_bodyr
function rlk:bal/ui/draw
function rlk:boss/raiden/p3/floor
scoreboard players set #mbFloorHit mb 0
# 앞 페이즈를 끝낸 타격은 불꽃을 껐다(combat/apply 의 #spk): 여기서 다시 켠다
scoreboard players set #spk tmp 1
scoreboard players set #dc rdm -2
scoreboard players set #mv rdm -1
function rlk:boss/raiden/core/ev0
scoreboard players set #btRun tmp 0
scoreboard players set #rdy rdm 38
scoreboard players set #rec rdm 38
scoreboard players set #stg rdm 40
scoreboard players set #ok rdm 64
scoreboard players set #ot rdm 0
function rlk:boss/raiden/rig3/play/p3_ready
function rlk:boss/raiden/rig3/volt/v_b/low
function rlk:mboss/music/stop
function rlk:mboss/music/set {ph:1}
scoreboard players set #mbBarOff mb 0
