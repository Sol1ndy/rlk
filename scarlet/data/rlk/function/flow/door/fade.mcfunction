# 라이덴이 무릎을 꿇은 동안 화면이 어두워진다 (실행자 없음; boss/raiden/core/yield/tick). 20틱 뒤 flow/door/won 이 검은 화면을 이어받는다
scoreboard players set @a[tag=player] hudHold 40
title @a[tag=player] actionbar ""
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:18,hold:100,out:0}
