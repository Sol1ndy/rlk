# @s = 플레이어. 플레이어의 다음 행동(받은 패링 · 닷지 · 평타)이 박자의 아바타 동작을 끊는다: 새 클립이 스스로 끊는다(char/motion/go/*). 무기의 빛 ·
# 붉은 기운은 박자의 시간표대로 남는다
# 퍼펙트 닷지의 넘는 동작은 그 사이에 플레이어가 다른 행동을 했으면 하지 않는다(#btAct cb; beat/start_d 가 0 으로)
scoreboard players set #btAct cb 1
