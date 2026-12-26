# 흐름 훅: rlk:field/build/start 가 골짜기와 경기장을 다 지었다(field/build/done; 실행자 없음). 처음 짓기와 다시 짓기 모두.
# 짓기의 경기장 단계가 건 경기장 상자의 청크 고정(mboss/ar/hr_field/fl_on)은 여기서 푼다(홍련전이 다시 건다). 세계 스폰 = 맵의 스폰.
# 새로 지은 맵은 관문이 모두 열려 있고 경기장 틈은 닫혀 있다: 흐름이 원하는 상태로 다시 맞춘다. 일심정토가 아직 없으면 이어서 짓고, 대기 칸의 플레이어는 그 뒤에
# 스폰으로(flow/hold/tick).
execute unless score #spOn mb matches 1 unless score #mbLive mb matches 1 unless score #spWait mb matches 1 unless score #mbArBuild mb matches 1.. run function rlk:mboss/ar/hr_field/fl_off
function rlk:flow/wspawn with storage rlk:field map.spawn
function rlk:flow/gate/dirty_all
execute unless data storage rlk:mboss built_rd_plane run function rlk:flow/arena/plane
execute if score #flHold fl matches 1 as @a[tag=player,limit=1] at @s run function rlk:flow/hold/tick
