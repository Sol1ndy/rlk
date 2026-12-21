# 싸우던 공터에서 쓰러짐 (@s = 플레이어; flow/on_death): 그 공터를 처음 상태로 — 남은 몹을 지우고(세대를 올려 읽히지 않은 청크의 것도),
# 관문은 닫힌 채 두고, 공터 입구(trig, 걷는 방향)로. 입구는 공터 원 안이라 다음 틱에 다시 시작한다(몹 · 글 다시; flow/zone/start)
scoreboard players set #flZs fl 0
scoreboard players add #flGen fl 1
kill @e[tag=rlk_fl_placeholder,tag=!rlk_fl_dm]
function rlk:flow/go with storage rlk:flow zc.tp
function rlk:flow/spawnpt with storage rlk:flow zc.tp
