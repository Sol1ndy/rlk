# 세계 틱의 자세와 이펙트가 다 놓인 뒤: 둘레의 세계 쪽 디스플레이(보스의 리그 · 칼의 빛 · 이펙트 카드 · 예고의 빛)가 저마다 남은 움직임을 #btF 배로
# 늘여 이어 가게 한다(st/one). 플레이어 쪽(아바타 · 그 이펙트)은 제 속도라 건드리지 않는다.
# 디스플레이의 NBT 를 쓰면 클라이언트가 보간을 처음부터 다시 돌린다(Display.readAdditionalSaveData 가 start_interpolation 을 늘 강제로 보냄).
# 같은 쓰기에 그림자 세기를 조금 바꿔 넣으면(그림자가 없는 디스플레이라 보이지 않는다) "지금 보이는 모습에서 목표까지 새 길이로" 가 된다
# (tools/dev/plan/combat/vp_progress.md). 값은 부를 때마다 다르다: 0.99 0.95 0.91 0.89, 되돌릴 때 1(st/off)
scoreboard players set #btSt cb 1
scoreboard players set #sN cb 99
scoreboard players operation #sN cb -= #btA cb
data modify storage rlk:bt w set value {}
execute store result storage rlk:bt w.shadow_strength float 0.01 run scoreboard players get #sN cb
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] run scoreboard players operation #btT cb = @s hrRigT
# (라이덴의 클립의 틱)
execute as @e[type=minecraft:husk,tag=rlk_mb_body,tag=rlk_mb_raiden,limit=1] run scoreboard players operation #btT cb = @s rdRigT
execute at @e[tag=rlk_body,limit=1] as @e[type=#rlk:beat_disp,tag=rlk_mb_aux,tag=!rlk_pet,tag=!rlk_hr_deco,distance=..48] run function rlk:player/def/beat/st/one
execute as @e[type=minecraft:text_display,tag=rlk_cb_w] run function rlk:player/def/beat/st/one
