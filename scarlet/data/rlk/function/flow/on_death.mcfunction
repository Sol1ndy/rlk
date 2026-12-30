# 흐름 훅: 플레이어가 쓰러져 돌아옴 (@s = 플레이어). 부르는 곳: player/hook_respawn(사망 공간의 「돌아가기」 · 바닐라 부활; 홍련전은
# 그 전에 mboss/cleanup 으로 접혔다), player/death/leave(사망 연출 중 밖에서 되살렸고 죽은 자리를 모름). 언제나 체력을 가득 채운다.
#   전투(#flSt 6): 홍련이면 경기장 입구(맵의 arena.respawn), 다시 걸어 들어가면 CS0 부터 다시 시작(flow/arena/back). 라이덴이면 문 앞(flow/door/back)
#   싸우던 공터: 그 공터의 입구로, 남은 몹은 지우고 관문은 닫힌 채(다시 들어서면 몹 · 글이 다시; flow/zone/retry)
#   이야기의 검은 화면 · 오프닝의 장면 · 문 앞의 대화(/kill · 공허로 죽음): 그것을 처음부터 다시
#   그 밖: 마지막 체크포인트(rlk:flow cp)
scoreboard players operation @s curHealth = @s maxHealth
execute unless score #fieldBuilt field matches 1 run return run function rlk:flow/hold/start
execute unless score #flPl fl matches 1 run return run function rlk:flow/intro
# 돌아갈 자리(체크포인트)의 청크: 사망 연출 동안 flow/tick 이 고정해 두었다. 홍련전 정리(mboss/cleanup → 경기장 상자 fl_off)가 입구 청크의
# 고정까지 막 풀었을 수 있으니 다시 잡는다(flow/fc_set). 아래 이동은 모두 flow/go(읽힌 청크면 바로)
function rlk:flow/fc_set with storage rlk:flow cp
execute if score #flSt fl matches 6 run return run function rlk:flow/arena/back
execute if score #opP fl matches 1.. run return run function rlk:flow/op/black/again
execute if score #flSy fl matches 2..3 run return run function rlk:flow/op/resume
execute if score #flSy fl matches 5 run return run function rlk:flow/op/resume
execute if score #flSy fl matches 8 run return run function rlk:flow/op/resume
execute if score #stOn st matches 1 run function rlk:story/stop
execute if score #flSt fl matches 1..4 if score #flZs fl matches 1 run return run function rlk:flow/zone/retry
function rlk:flow/go with storage rlk:flow cp
function rlk:flow/spawnpt with storage rlk:flow cp
