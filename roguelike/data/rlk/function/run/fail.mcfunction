# 런 실패 (@s = 죽었다가 부활한 플레이어): 방을 치우고 캐릭터 초기화
function rlk:run/end
function rlk:player/reset_one
# round D (레인 DS): 사망 공간의 「돌아가기」로 온 길(#dthFin tmp 1)에서는 큰 제목을 띄우지 않는다 — 제목 줄은 검은 화면(player/death/fade)의 것이고
# 사망 공간이 이미 알렸다. 아래의 채팅 줄은 그대로. 바닐라 사망 → 부활의 길은 예전과 같다
execute unless score #dthFin tmp matches 1 run title @s times 10 50 20
execute unless score #dthFin tmp matches 1 run scoreboard players set @s ttlT 80
execute unless score #dthFin tmp matches 1 run title @s subtitle {"text":"처음부터 다시 시작합니다","color":"gray"}
execute unless score #dthFin tmp matches 1 run title @s title {"text":"런 실패","color":"#E06A5A","bold":true}
execute unless score #dthFin tmp matches 1 run scoreboard players set @s vBig 70
tellraw @s [{"text":"[런] ","color":"red","bold":true},{"text":"쓰러졌습니다. ","color":"gray","bold":false},{"text":"/function rlk:run/start","color":"yellow","bold":false,"click_event":{"action":"suggest_command","command":"/function rlk:run/start"}},{"text":" 로 다시 도전하세요.","color":"gray","bold":false}]
# 로비로
function rlk:lobby/go
