# 사망 공간 짓기 (오버월드에서 실행; player/death/enter 가 처음 쓸 때). 검은 콘크리트 상자: x 113~127 · y 188~202 ·
# z 0~10(12-13c: 안쪽 면은 검은 안감이 덮는다, ui_draw) — 청크 (7,0), load 의 forceload(113 0 127 10)로 늘 불러와져 있다. 플레이어는 기둥 위 한 칸(120 195 3, 방벽으로 둘러쌈)의
# 받침에 앉아(player/death/seat: 움직일 수 없음) 남쪽(+z)을 본다. 아바타가 서는 칸(120 196~198 7)에는 빛 블록: 검은 방에서도 몸이 밝게 보인다
fill 113 188 0 127 202 10 minecraft:black_concrete hollow
# 발밑 기둥은 방벽(12-13c: 야간 투시에서 콘크리트 질감이 보였다 — 벽 · 바닥은 검은 안감 player/death/ui_draw 가 덮고, 기둥은 보이지 않는 블록으로)
fill 120 189 3 120 194 3 minecraft:barrier
fill 119 195 3 119 196 3 minecraft:barrier
fill 121 195 3 121 196 3 minecraft:barrier
fill 120 195 2 120 196 2 minecraft:barrier
fill 120 195 4 120 196 4 minecraft:barrier
setblock 120 197 3 minecraft:barrier
fill 120 196 7 120 198 7 minecraft:light[level=15]
