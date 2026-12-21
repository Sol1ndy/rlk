# 흐름 훅: 플레이어가 들어옴 (@s = 'player' 태그의 플레이어, at @s). 부르는 곳(모두 홍련전 밖에서만):
#   player/join/first · player/join/rejoin · player/join/claim(player/reset_one 뒤) · rlk:load(리로드; flow/init 이 #flRl fl 1)
# 맵이 아직 없으면 스폰 위 대기 칸에서 기다리게 하고(flow/hold/*), 처음이면 스폰 공터에 세운다(flow/intro). 그 밖에는 자리를 옮기지 않는다.
execute unless score #fieldBuilt field matches 1 run return run function rlk:flow/hold/start
execute if score #flHold fl matches 1 run return run function rlk:flow/hold/end
execute unless score #flPl fl matches 1 run return run function rlk:flow/intro
# 리로드: 아무것도 하지 않는다
execute if score #flRl fl matches 1 run return 0
# 다시 접속: 클라이언트는 1인칭으로 시작하므로 F5 안내를 다시
tellraw @s {nbt:"txt.f5",storage:"rlk:flow",interpret:true}
