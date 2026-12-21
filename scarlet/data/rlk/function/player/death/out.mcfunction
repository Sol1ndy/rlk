# @s = 플레이어, 아직 사망 공간 안(player/hook_respawn · player/death/leave: flow/on_death 가 옮기지 않았음). 죽은 자리(rlk:death ret)로 돌려보내고,
# 그 자리를 모르면 특수 보스 홍련의 경기장 시작 자리(레지스트리 start: storage rlk:mboss sbyid.scarlet.start)로
execute if data storage rlk:death ret.x run return run function rlk:player/death/tp_ret with storage rlk:death ret
execute if data storage rlk:mboss sbyid.scarlet.start run function rlk:mboss/tp_start with storage rlk:mboss sbyid.scarlet.start
function rlk:view/sync
