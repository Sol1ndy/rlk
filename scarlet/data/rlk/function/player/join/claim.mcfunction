# 'player' 태그가 아무에게도 없고 접속한 사람이 한 명뿐이면 그 사람에게 (@s = 플레이어)
tag @s add player
function rlk:player/reset_one
# 흐름 훅 on_join 은 홍련 전투 밖에서만 (#spOn / #mbLive 가 1 이면 안 부른다: 전투 중 재접속은 보스 쪽 pause / resume 이 맡는다)
execute unless score #mbLive mb matches 1 unless score #spOn mb matches 1 at @s run function rlk:flow/on_join
