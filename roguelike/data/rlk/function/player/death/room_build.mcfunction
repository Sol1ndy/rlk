# 사망 공간 짓기 (오버월드에서 실행; player/death/enter 가 처음 쓸 때). 아이템 선택 공간(x 96~111) 옆의 검은 콘크리트 상자: x 113~127 · y 188~202 ·
# z 0~10 — 청크 (7,0), 로비의 forceload(80 14 134 64)로 늘 불러와져 있다. 플레이어는 기둥 위 한 칸(120 195 3, 방벽으로 둘러 움직일 수 없음)에서
# 남쪽(+z)을 본다. 아바타가 서는 칸(120 196~198 7)에는 빛 블록: 검은 방에서도 몸이 밝게 보인다
fill 113 188 0 127 202 10 minecraft:black_concrete hollow
fill 120 189 3 120 194 3 minecraft:black_concrete
fill 119 195 3 119 196 3 minecraft:barrier
fill 121 195 3 121 196 3 minecraft:barrier
fill 120 195 2 120 196 2 minecraft:barrier
fill 120 195 4 120 196 4 minecraft:barrier
setblock 120 197 3 minecraft:barrier
fill 120 196 7 120 198 7 minecraft:light[level=15]
