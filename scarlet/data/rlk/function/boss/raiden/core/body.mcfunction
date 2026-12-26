# 싸우는 틱의 끝(@s = 몸, at 그 자리): 아바타가 가까이 있을 때만 거리를 지킨다
execute positioned ~ 201 ~ if entity @e[tag=rlk_body,distance=..1.9] run function rlk:boss/raiden/core/sep/go
