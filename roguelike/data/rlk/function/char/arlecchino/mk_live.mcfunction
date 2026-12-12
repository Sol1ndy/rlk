# round Z (레인 ZC; char/arlecchino/tick 에서, 표식이나 핏값이 남아 있는 동안만): 새 표식은 키우고, 끝난 것은 지우고, 아무것도 안 남으면 쉰다
execute if entity @e[tag=rlk_armk_new,limit=1] run function rlk:char/arlecchino/mk_grow
function rlk:char/arlecchino/mk_clean
execute unless entity @e[tag=rlk_armk,limit=1] unless entity @e[tag=rlk_armd,limit=1] run scoreboard players set #arMkOff tmp 1
