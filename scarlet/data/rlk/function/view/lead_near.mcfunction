# 홍련의 몸 2.2칸 안에서 걷는 틱 (@s = 플레이어; view/move): 속도가 앞 틱보다 줄었으면 첫 걸음을 고치지 않는다(#lt view 0)
scoreboard players operation #lq view = #mx view
scoreboard players operation #lq view *= #mx view
scoreboard players operation #ld view = #mz view
scoreboard players operation #ld view *= #mz view
scoreboard players operation #lq view += #ld view
scoreboard players operation #lv view = #vOX view
scoreboard players operation #lv view *= #vOX view
scoreboard players operation #ld view = #vOZ view
scoreboard players operation #ld view *= #vOZ view
scoreboard players operation #lv view += #ld view
execute if score #lq view < #lv view run scoreboard players set #lt view 0
