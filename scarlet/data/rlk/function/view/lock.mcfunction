# 가까운 적 고르기 (@s = 플레이어, 숄더뷰; player/def/guard, 이동 키 없이 나가는 평타 · 스킬: combat/face): 칠 적을 하나 골라(rlk_lock) 몸을 그쪽으로 돌린다. 전진(combat/lunge)과
# 판정(combat/strike)은 몸의 방향을 쓰므로 함께 그 적을 향한다. 조준선이 적(또는 그 발치)에 있으면 그 적, 아니면 몸 앞 약 55도 · 5칸 안에서 앞쪽에 가까운 적, 없으면 화면 앞의 같은 범위.
# 고른 적은 칠 때까지 계속 본다(view/aim → face_tg); 다음 타 · 가드가 다시 고르거나 푼다
execute at @e[tag=rlk_aim,limit=1] as @e[tag=rlk_mob,distance=..2.2] at @s if entity @e[tag=rlk_av,distance=..5.5] run tag @s add rlk_lkc
execute at @e[tag=rlk_aim,limit=1] run tag @e[tag=rlk_lkc,sort=nearest,limit=1] add rlk_lock
execute unless entity @e[tag=rlk_lock,limit=1] at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 run function rlk:view/lock_front
# 몸 앞에도 없으면 화면이 보는 쪽의 가까운 적: 물러난(S) 뒤나 닷지한 뒤 몸이 등을 돌리고 서 있어도, 화면 앞의 적을 두고 허공을 베지 않는다
execute unless entity @e[tag=rlk_lock,limit=1] at @e[tag=rlk_av,limit=1] rotated as @s rotated ~ 0 run function rlk:view/lock_front
tag @e[tag=rlk_lkc] remove rlk_lkc
execute if entity @e[tag=rlk_lock,limit=1] run function rlk:view/face_tg
