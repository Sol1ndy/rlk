# 패턴 소용돌이로 던진 칼 (반대로)의 제 몫(@s = 라이덴의 몸, 패턴의 0틱): 지금 플레이어의 자리와 카메라가 보는 쪽이 이 클립의 틀이다. 오른쪽에 설 수 없으면 하지 않는다
scoreboard players set #alG rdm 0
scoreboard players set #alP rdm 2
execute if score #alSt rdm matches 1..3 if function rlk:boss/raiden/ally/seen run return run function rlk:boss/raiden/ally/part/gate_b_go
execute if score #alSt rdm matches 5..7 if function rlk:boss/raiden/ally/seen run return run function rlk:boss/raiden/ally/part/come
scoreboard players set #alP rdm 0
