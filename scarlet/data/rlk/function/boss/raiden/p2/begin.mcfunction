# 2페이즈의 싸움이 시작된다(@s = 몸, at 그 자리). 장면 c 의 끝(flow/op/done_c)과 시험이 부른다. #dk #fo 는 부르는 쪽이 정한다(1페이즈에서 오면 0)
execute unless score #ph rdm matches 3 run return 0
scoreboard players set #ph rdm 4
# 플레이어의 체력은 가득 찬 채로 시작한다(에너지는 그대로). 장면이 화면의 막대를 감추고 있는 틱이라 차오르는 것은 보이지 않는다
execute as @a[tag=player,scores={dead=0}] run scoreboard players operation @s curHealth = @s maxHealth
# 균형은 이 페이즈에 없다: 그 줄도 걷는다
scoreboard players set @s balMax 0
scoreboard players set @s bal 0
scoreboard players set @s balT 0
scoreboard players set @s balF 0
data remove storage rlk:bal brow
scoreboard players set #mbBalOff mb 1
tag @s remove rlk_mb_inv
tag @s remove rlk_bal_hid
tag @s remove rlk_bal_pend
tag @s add rlk_bodyr
scoreboard players set #dp rdm 0
scoreboard players set #dch rdm 0
scoreboard players set #dtr rdm 0
scoreboard players set #dst rdm 0
scoreboard players set #lf rdm 0
scoreboard players set #opn rdm 0
scoreboard players set #rec rdm 0
scoreboard players set #stg rdm 0
scoreboard players set #nx rdm 0
scoreboard players set #gv rdm 0
scoreboard players set #skc rdm 0
scoreboard players set #hitn rdm 0
scoreboard players set #chip rdm 0
scoreboard players set #chf rdm 0
function rlk:boss/raiden/p2/still
# 앞서 쓴 스킬은 세지 않는다
scoreboard players operation #cst rdm = #cs sk
# 1페이즈를 끝낸 타격은 불꽃을 껐다(combat/apply 의 #spk): 여기서 다시 켠다
scoreboard players set #spk tmp 1
scoreboard players set #rec rdm 20
scoreboard players set #mv rdm -1
scoreboard players set #dc rdm -2
function rlk:boss/raiden/core/ev0
scoreboard players set #btRun tmp 0
# 체력바는 다음 틱의 mboss/bars 가 띄운다: 여기서 바로 띄우면 한 틱 동안 1페이즈의 그림(균형 줄)이 보인다
scoreboard players set #mbBarOff mb 0
function rlk:boss/raiden/p2/look
execute if score #dk rdm matches ..3 if score #mbMusPh mb matches 0 run function rlk:mboss/music/set {ph:1}
execute if score #dk rdm matches 4.. run function rlk:boss/raiden/p2/calm
function rlk:boss/raiden/p2/idle
