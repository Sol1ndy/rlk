# 방향키를 누른 닷지(내딛는 걸음)의 시작 (@s = 플레이어; player/dash_dir). 방향을 바꾸는 중이거나 막 걷기 시작했으면 이번 틱에 건 걸음은 아직 느리거나
# 반대쪽이라(view/steer · start_slow), 그대로 두면 닷지가 짧아진다: 누른 방향의 제 속도로 다시 건다(#vDg view 1 = view/move 가 그 둘을 건너뛴다)
scoreboard players set #vDg view 1
function rlk:view/move
scoreboard players set #vDg view 0
