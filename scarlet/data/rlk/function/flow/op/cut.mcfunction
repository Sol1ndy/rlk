# 이야기가 세워 둔 것을 모두 걷는다 (실행자 없음; flow/reset · flow/test/pre · flow/uninstall, 몇 번 불러도 된다): 장면 · 검은 화면 · 함께 걷는 홍련 · 그녀가 한 말 · 문 앞의 키 그림 ·
# 일심정토의 땅
execute if score #stOn st matches 1 run function rlk:story/stop
execute if score #opP fl matches 1.. run function rlk:flow/op/black/off
function rlk:flow/cp/off
function rlk:flow/ls/off
function rlk:flow/door/key_off
execute if score #opF fl matches 1 run function rlk:flow/op/plane_off
scoreboard players set #flBs fl 0
