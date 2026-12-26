# 땅이 보인다 (실행자 없음; flow/op/black/tick): 덮은 까닭이던 일로. 장면은 저마다 제 검은 화면으로 이어받는다(장면 d 에는 없어 여기서 걷는다). 장면 b 의 대사에 플레이어의 이름이 나온다
execute if score #opK fl matches 3 run return run function rlk:flow/door/fight
scoreboard players set #opP fl 0
execute as @a[tag=player] run function rlk:char/motion/control/unlock
execute if score #opK fl matches 1..2 as @a[tag=player,limit=1] at @s run function rlk:view/talk/name/get
execute if score #opK fl matches 1 run return run function rlk:story/go {s:"a"}
execute if score #opK fl matches 2 run return run function rlk:story/go {s:"b"}
execute if score #opK fl matches 4 run return run function rlk:flow/door/out
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:6,out:12}
function rlk:flow/door/talk
