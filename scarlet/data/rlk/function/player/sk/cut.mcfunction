# 스킬 · 넉다운 · 날아가는 검기를 조용히 치운다 (@s = 플레이어): 연출 카메라에 잡힌 매 틱 · 사망 · 다시 접속(player/dodge/cut), 되살아남 · 처음 상태로
# (player/sk/respawn). 여러 번 불러도 같다. 소리도 새 그림도 내지 않는다
kill @e[type=minecraft:marker,tag=rlk_sk_wv]
execute if entity @e[tag=rlk_sk_fx,limit=1] run function rlk:player/sk/fx/clear
execute if score #id sk matches 0 if score #kd sk matches 0 if score #gr sk matches 0 if score #rdy sk matches 0 if score #rq sk matches 0 if score #hitStr sk matches 0 run return 0
scoreboard players set #sa sk 0
function rlk:player/sk/stop
execute if score @s pmClip matches 14..26 run function rlk:char/motion/finish
