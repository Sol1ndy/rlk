# 피격 숫자 표시 (입력: #hurtDmg). scarlet/ 팩: 모든 피해가 물리 = 빨강
execute store result storage rlk:combat hd int 1 run scoreboard players get #hurtDmg tmp
data modify storage rlk:combat col set value "red"
function rlk:player/hurt_text_macro with storage rlk:combat
