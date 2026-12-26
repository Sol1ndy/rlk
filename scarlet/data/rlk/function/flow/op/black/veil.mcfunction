# 덮개 한 장 (실행자 없음; 200틱짜리를 40틱마다 다시 덮는다)
scoreboard players set #opC fl 0
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:200,out:0}
title @a[tag=player] actionbar ""
