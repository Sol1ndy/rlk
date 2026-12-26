# 함께 걷는 홍련의 한 틱 (실행자 없음; flow/tick, 이야기 4 ~ 6 이고 장면 · 전투 · 검은 화면이 아닌 때). 몸은 표식 rlk_cp 와 홍련의 리그(boss/scarlet/rig)뿐이다: 맞지 않고, 싸우지 않고,
# 길과 관문을 막지 않는다. 표식도 리그의 부품과 같은 태그(rlk_hr_part)를 달아 명령 하나로 함께 옮긴다. 가는 곳은 표식 rlk_cp_to, 처졌을 때 따라오는 발자취는 rlk_cp_bc.
# #cpSt 0 선다 · 1 걷는다 · 2 달린다 · 3 플레이어 쪽으로 돌아선다 · 4 막힌 것을 비켜 간다 · 5 갈 쪽으로 돈다 / #cpC 도는 동작 0 op_stand · 1 op_walk · 2 op_run · 3 op_smile / #cpS 1 플레이어의 왼쪽 · 2 오른쪽 / #cpG 세대(표식의 flGn)
# 퍼펙트 패링 · 닷지의 박자가 세계를 멈춘 틱에는 함께 선다
execute unless score #btHold cb matches 1 as @e[type=minecraft:marker,tag=rlk_cp,limit=1] at @s run return run function rlk:flow/cp/live
execute if score #btHold cb matches 1 run return 0
# 없다: 먼 이동 뒤면(#cpP -1) 바로, 아니면 2초를 기다려 본 뒤(세계를 다시 열면 그녀가 선 청크가 조금 늦게 읽힌다) 새로 세운다
scoreboard players add #cpI fl 1
execute if score #cpP fl matches -1 run scoreboard players set #cpI fl 40
execute if score #cpI fl matches 40.. if entity @e[tag=rlk_body,limit=1] run function rlk:flow/cp/on
