# (매크로 k in; 실행자 없음) 화면을 in 틱에 걸쳐 검게 덮고, 그 아래에서 먼 자리로 옮기고, 땅이 클라이언트에 닿은 뒤(40틱) 다음 일로 넘어간다(flow/op/black/tick 이 잇는다).
# k = 1 장면 a · 2 장면 b · 3 라이덴과의 싸움 · 4 문 앞(싸움이 끝난 뒤 · 물러난 뒤) · 5 장면 d
$scoreboard players set #opK fl $(k)
$scoreboard players set #opI fl $(in)
scoreboard players set #opP fl 1
scoreboard players set #opT fl 0
scoreboard players set @a[tag=player] hudHold 2
$function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:$(in),hold:200,out:0}
title @a[tag=player] actionbar ""
