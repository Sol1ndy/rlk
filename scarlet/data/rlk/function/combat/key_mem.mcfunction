# 평타 · 스킬을 누른 순간의 이동 키를 기억한다 (@s = 플레이어; combat/on_attack · player/sk/in/used · ask_b): atkBF 앞뒤 · atkBS 옆. 앞 동작이 끝나기를 기다렸다가 나가는 타가
# 시작하는 틱에 아무 키도 누르고 있지 않으면 이쪽으로 나간다(combat/face)
function rlk:view/keys
scoreboard players operation @s atkBF = #f view
scoreboard players operation @s atkBS = #s view
