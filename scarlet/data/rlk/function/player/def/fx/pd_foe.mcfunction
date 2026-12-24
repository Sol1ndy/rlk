# 퍼펙트 닷지: 칼이 빗나간 홍련이 붉게 물든다 (@s = 홍련의 몸, at @s): 붉은 분홍 윤곽선(#FB7498, 세계 틱 넷 = 느린 화면의 끝인 8틱까지; 리그의 시계가 끈다)과
# 등 뒤의 붉은 안개 한 장
function rlk:boss/scarlet/rig/outline {c:16479384,t:4,s:92}
execute positioned ~ ~1.15 ~ run function rlk:player/def/fx/g/foe_mist
# 몸빛도 함께: 다른 몸빛(패턴의 빛 · 분신)을 띠고 있지 않을 때만. 되돌리는 곳은 player/def/beat/d/a8 · beat/end
execute if score @s hrRigForm matches 0 run function rlk:boss/scarlet/rig/look/form/red
