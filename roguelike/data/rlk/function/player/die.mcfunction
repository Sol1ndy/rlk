# 체력 0 (@s = 플레이어)
# round D (레인 DS): 플레이어를 죽이지 않는다(kill @s 없음). dead 1 로 두고 사망 연출(player/death/start: 사망 동작 → 화면이 어두워짐 → 사망 공간 →
# 「돌아가기」에서 예전의 '죽은 뒤' player/on_respawn · player/hook_respawn)을 시작한다. 연출 중에 다시 온 사망 신호(보스의 즉사 판정 등)는 무시
execute if score @s dthP matches 1.. run return 0
# 이미 죽어 있는 동안(dead 1 · 연출 밖: 바닐라 사망 화면 — /kill · 공허)에 온 사망 신호도 아무것도 하지 않는다(예전에는 kill 을 한 번 더 했을 뿐)
execute if score @s dead matches 1 run return 0
# 로노바: 불사의 저주(맵마다 한 번 되살아남). 클립 정리(char/motion/cleanup)는 예전처럼 되살아남 앞에서 한다
execute if score #charN tmp matches 7 unless score @s rnRev matches 1.. run function rlk:char/motion/cleanup
execute if score #charN tmp matches 7 unless score @s rnRev matches 1.. run return run function rlk:char/ronova/revive
# 사망 연출의 길에서는 클립을 여기서 정리하지 않는다: 사망 동작(player/death/pose_on)이 지금 보이는 자세에서 이어 받는다(계약: "whatever the
# avatar is"). 동작이 가져가지 않은 클립 · 걸음 상태는 다음 char/motion/tick 의 dead 줄이 예전처럼 정리한다
scoreboard players set @s curHealth 0
scoreboard players set @s dead 1
function rlk:player/death/start
