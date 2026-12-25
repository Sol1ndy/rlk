# The ending (hr_design §3.5): the low cut, the clashes, the run, the fight in the air, the landing, the sheathe, lines 17-23, the hat tip; H at its end, held, while she goes with the petals and the lens comes home (api.END_TAIL; no coda in scarlet/).
# 잠금이 없는 첫 틱 (이 틱의 뒤쪽에서 mboss/cam/release 가 플레이어를 놓아준다): 무대가 사라진다. 카메라와 배우는 여기서 치우지 않는다: 플레이어가 그 화면
# 그대로 자기 시점에 앉은 뒤에 mboss/cam/release 가 치운다. 잡혀 있지 않으면(개발자 모드) 여기서 치운다.
kill @e[type=minecraft:marker,tag=rlk_hr_stage]
kill @e[type=minecraft:marker,tag=rlk_hr_stage2]
scoreboard players set #sq_h hr 0
function rlk:view/skip/off
scoreboard players set #sq_skd hr 0
execute if entity @a[tag=player,tag=rlk_mb_camh] if entity @e[type=minecraft:marker,tag=rlk_mb_camp,limit=1] run return 0
function rlk:mboss/cam/kill
function rlk:char/cine/stop
