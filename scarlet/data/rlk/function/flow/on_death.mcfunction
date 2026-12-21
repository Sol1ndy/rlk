# 흐름 훅: 플레이어가 쓰러져 사망 공간에서 돌아옴 (@s = 플레이어). 지금은 아무것도 하지 않는다(흐름 레인이 채운다: 실패 화면 · 다시 하기 등).
# 예전의 로비 복귀 · 런 실패 · 「다시 하기」 자리. 부르는 곳:
#   player/hook_respawn  사망 공간의 「돌아가기」(player/death/finish → player/on_respawn) 또는 바닐라 부활. 보스 전투가 켜져 있었으면
#                        그 전에 mboss/cleanup 으로 접혀 있다(처치가 아님: flow/on_clear 는 돌지 않음)
#   player/death/leave   사망 연출 중에 밖에서 되살렸는데 죽은 자리를 모를 때
# 이 훅이 플레이어를 옮기지 않으면 player/death/out 이 죽은 자리(없으면 홍련 경기장 시작 자리)로 돌려보낸다.
# 다시 싸우게 하려면: function rlk:mboss/sp/start {id:"scarlet"}
