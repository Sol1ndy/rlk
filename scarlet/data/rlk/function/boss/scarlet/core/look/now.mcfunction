# 부탁한 모습(#hrLook)으로 이 틱에 다 바꾼다: 건너뛴 장면이 서는 첫 화면부터 들판이 제 빛깔이어야 한다. 모습을 바꾸는 일은 두 조각이고, 도는 일이 있으면 그것부터
# 마친다. 예약돼 있던 틱은 할 일이 없으면 그냥 돌아온다.
execute if score #mbArBuild mb matches 1.. run function rlk:mboss/arena/job_tick
execute if score #mbArBuild mb matches 1.. run function rlk:mboss/arena/job_tick
function rlk:boss/scarlet/core/look
execute if score #mbArBuild mb matches 1.. run function rlk:mboss/arena/job_tick
execute if score #mbArBuild mb matches 1.. run function rlk:mboss/arena/job_tick
