# 일심정토(경기장 rd_plane)를 지어 둔다 (실행자 없음). 새 세계: 골짜기와 홍련의 경기장 다음에 이어서(flow/on_field_built · flow/hold/tick 이 기다린다). 이 판 앞에 지은 세계: 노는 동안
# 뒤에서 한 번(flow/init 이 #flRp 1, flow/tick 이 1초마다 다시 부른다). 도장이 있으면 끝난 것이다
execute if data storage rlk:mboss built_rd_plane run return run function rlk:flow/arena/plane_done
scoreboard players set #flRp fl 1
execute if score #mbArBuild mb matches 1.. run return 0
function rlk:flow/op/plane_on
execute in minecraft:overworld run function rlk:mboss/arena/rd_plane/build
