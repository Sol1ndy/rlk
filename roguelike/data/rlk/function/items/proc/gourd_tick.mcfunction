scoreboard players add #gourdT itv 1
# #gourdInt 틱마다 회복 (강화 단계로 조정)
execute if score #gourdT itv >= #gourdInt tmp run function rlk:items/proc/gourd_heal
execute if score #gourdT itv >= #gourdInt tmp run scoreboard players set #gourdT itv 0
# 회복하는 틱은 깨어 있는 틱이어야 한다(회복이 다른 아이템의 예약 · 타이머를 건드림; items/hook/tick_player): 2틱 앞에서 깨운다
scoreboard players operation #gourdW itv = #gourdInt tmp
scoreboard players operation #gourdW itv -= #gourdT itv
execute if score #gourdW itv matches ..2 run scoreboard players operation #itAw itv > #st2 tmp
