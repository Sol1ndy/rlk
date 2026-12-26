# 일심정토가 지어져 있고 읽혔나 (실행자 없음; flow/op/black/load, 그 뒤 10틱마다). 짓기 · 확인이 끝나면 엔진이 그 땅을 놓으므로 물을 때마다 다시 붙든다. 도장이 있으면 읽힐 때까지
# 기다렸다가 묻고(읽히기 전에 물으면 엔진이 확인 일을 걸고, 끝나며 땅을 놓는다), 없거나 옛 판이면 짓는 일이 여기서 시작된다
scoreboard players set #opT fl 0
function rlk:flow/op/plane_on
execute if data storage rlk:mboss built_rd_plane unless function rlk:mboss/ar/rd_plane/loaded run return 0
execute unless function rlk:mboss/ar/rd_plane/ensure run return 0
function rlk:flow/op/black/move
