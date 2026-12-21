# 부활 시 추가 처리 지점 (@s = 플레이어)
# 보스 테스트 중 쓰러짐: 캐릭터 초기화 없이 테스트만 끝내고 로비로
execute if score #rdTest rd matches 1 run return run function rlk:boss/raiden/test/defeat
execute if score #mbTest mb matches 1 run return run function rlk:mboss/test/defeat
execute if score #active room matches 1 run return run function rlk:run/fail
# round D (레인 DS): 사망 공간의 「돌아가기」(player/death/finish, #dthFin tmp 1)에서 위의 어느 것도 아니면 로비로. 바닐라 부활(/kill · 공허)은 예전 그대로
# 부활 지점(로비)에 서므로 이 줄을 타지 않는다
execute if score #dthFin tmp matches 1 run function rlk:lobby/go
