# 검은 화면 (@s = 플레이어, macro: in stay out = 틱). 제목 줄에 글꼴 rlk:fade 의 검은 사각형(U+E110, tools/build_fade.py: 어떤 화면보다 큼)을 띄운다.
# 밝기는 클라이언트가 프레임마다 섞는다(Hud.extractTitle: 들어오는 동안 0 → 255, 나가는 동안 255 → 0). 새 title 은 그 시간표를 처음부터 다시 시작한다
$title @s times $(in) $(stay) $(out)
title @s title [{"text":"","font":"rlk:fade","color":"white","shadow_color":0}]
