# 나란히 걷던 플레이어가 섰다 (@s = 표식, at @s; flow/cp/near) → 1 이 틱의 걸음은 끝났다: 네 틱을 더 걷고, 곁이면 그 자리에 선다(앞서 갔다가 되돌아오지 않는다). 카메라보다 뒤여도 우선 선다
scoreboard players add #cpT fl 1
execute if score #cpT fl matches ..3 run return fail
execute as @a[tag=player,limit=1] at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ rotated as @s rotated ~ 0 run function rlk:flow/cp/look
execute unless score #cpP fl matches -1 run scoreboard players set #cpP fl 1
execute if score #cpD fl matches 0 if score #cpA fl matches 0 run function rlk:flow/cp/set/stand
execute if score #cpH fl matches 1 run function rlk:flow/cp/set/stand
execute if score #cpSt fl matches 0 run return 1
return fail
