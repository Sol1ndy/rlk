# 보여 주기를 끝낸다 (@s = 플레이어, 태그 rlk_shw; settings/room/clean): 하던 스킬 · 이펙트 · 검기를 조용히 치우고 들어올 때 적어 둔 점수를 되돌린다. 리그는 지운다: 돌아간 자리에서 다시 선다.
# 밖에서 되살렸으면(rlk:fix: dead 0) 그 함수가 정한 처음 상태가 맞다: 되돌리지 않는다
function rlk:player/sk/cut
function rlk:player/sk/od/clear
function rlk:char/motion/cleanup
tag @s remove rlk_shw
execute if score @s dead matches 1 run function rlk:settings/room/sk/g/back
scoreboard objectives remove rlkKeep
execute in minecraft:overworld run fill 112 195 11 127 204 15 minecraft:air replace minecraft:barrier
