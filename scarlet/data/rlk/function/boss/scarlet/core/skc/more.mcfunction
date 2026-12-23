# 템페스트(#id sk 8)의 다음 타(@s = 몸, core/skc/go): 비틀거리기 시작한 지 4틱까지는 클립을 다시 틀지 않고 시계만 다시 센다. 3틱마다 오는 타에
# 매번 처음부터 틀면 몸을 젖힌 자세로 굳어 보인다. 이어 두면 한 타에 젖혀졌다가 다음 타에 돌아오고, 그다음 타에 또 젖혀진다.
scoreboard players set #ai_nx hr 0
execute if score #rec hr matches ..23 run scoreboard players set #rec hr 24
scoreboard players set #ai_fl hr 14
