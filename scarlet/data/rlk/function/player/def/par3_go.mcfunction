# @s = 플레이어, at 몸 eyes. 퍼펙트 패링의 보상과 효과(한 F 에 한 번)
# 보상 훅: scarlet/ 팩에는 원소전투 스킬이 없어 예전의 「스킬 재사용 대기 -1초」(char/cd_cut)는 없다. 새 보상은 이 함수에
function rlk:player/def/hook/pp_reward
# 균형치는 그 적의 자리에서 깎는다(마지막 칸이면 그로기가 거기서 시작: 취소할 공격 소품 · 섬광의 자리)
execute as @e[tag=rlk_hc_atk,limit=1] at @s run function rlk:bal/hit {n:1}
function rlk:player/def/fx/p3
# 이어 치는 공격의 마지막 타 앞(#btSm cb 1: beat/start_p)에는 발밑의 빛이 없다
execute if score #btSm cb matches 1 run return 0
# 발밑의 주황빛(홍련의 이펙트 키트 light, c 4): 막아 낸 베기의 자홍빛이 있던 자리를 대신한다. 경기장에서는 억새 끝의 높이에, 억새가 없는
# 골짜기에서는 바닥에 눕는다
execute at @e[tag=rlk_body,x=880,y=201,z=8,distance=..36,limit=1] positioned ~ ~0.62 ~ run return run function rlk:boss/scarlet/fx/p/light {r:25,c:4}
execute at @e[tag=rlk_body,limit=1] positioned ~ ~0.04 ~ run function rlk:boss/scarlet/fx/p/light {r:25,c:4}
