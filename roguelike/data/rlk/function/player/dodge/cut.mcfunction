# @s = 연출 잠금에 잡힌 플레이어(player/tick, 태그 rlk_mb_camh; 잠금의 둘째 틱부터 매 틱 — 첫 틱의 이동은 잠금이 시작되기 전 차례).
# round W (통합, wi_progress.md): 닷지 이동 · 웅크림이 잠금 속으로 이어지지 않게 끝낸다(round Y: 옆돌기의 대역 리그는 더블 닷지와 함께
# 없어졌다 — 대역 리그는 박자 동안만 돌고 박자가 스스로 거둔다)
scoreboard players set @s dashMoveT 0
execute if score #dgCr cb matches 1 run function rlk:player/dodge/stand
# round Y: 퍼펙트 닷지의 잔상(player/def/fx/pd_ghost: 투명 + 빛나는 마네킹 — 살아 있는 엔티티라 컷신의 관전 시점에는 반투명한 몸으로 보인다)이
# 떠 있으면(8틱 수명) 잠금 속에 남기지 않고 바로 치운다(fx/ghost_out: 사망 동작 없이 먼 청크로, 다음 틱에 거기서 지워짐)
execute as @e[tag=rlk_cb_ghost] run function rlk:player/def/fx/ghost_out
