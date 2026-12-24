# @s = 연출 잠금에 잡힌 플레이어(player/tick, 태그 rlk_mb_camh; 잠금의 둘째 틱부터 매 틱 — 첫 틱의 이동은 잠금이 시작되기 전 차례).
# 닷지 이동 · 걸음 · 아직 안 들어간 타격 · 선입력이 잠금(또는 사망 연출: player/death/start, 다시 접속: player/join/rejoin) 속으로 이어지지 않게 끝낸다
scoreboard players set @s dashMoveT 0
scoreboard players set @s atkHit 0
scoreboard players set @s atkBuf 0
scoreboard players set @s dgBuf 0
scoreboard players set @s stepT 0
# 조준을 붙드는 틱도: 남으면 풀린 뒤 이동 키와 상관없이 조준선을 본다(view/aim)
scoreboard players set @s vAimT 0
# 베타 스킬 · 넉다운 · 날아가는 검기
function rlk:player/sk/cut
# 기억한 점프도(view/move): 돌아온 뒤 아무것도 누르지 않았는데 한 번 뛰지 않게
scoreboard players set #jBuf view 0
# round Y: 퍼펙트 닷지의 잔상(player/def/fx/pd_ghost: 투명 + 빛나는 마네킹 — 살아 있는 엔티티라 컷신의 관전 시점에는 반투명한 몸으로 보인다)이
# 떠 있으면(8틱 수명) 잠금 속에 남기지 않고 바로 치운다(fx/ghost_out: 사망 동작 없이 먼 청크로, 다음 틱에 거기서 지워짐)
execute as @e[tag=rlk_cb_ghost] run function rlk:player/def/fx/ghost_out
