# 홍련의 필살기(공간 참)의 둘째 베기의 화면 (p/ult 의 44틱, 판정 2틱 전): 식은 금(ult_a)을 빼고 떨어져 나갈 조각(ult_b, tools/post_fx/ult.py)을 건다.
# 효과는 41틱에 게임의 그림 그대로가 되고, 그때 예약이 뺀다. 공격이 끊기면 view/post/ult_off 가 바로 뺀다
posteffect remove @a[tag=player,scores={dead=0}] rlk:ult_a
posteffect add @a[tag=player,scores={dead=0}] rlk:ult_b
schedule function rlk:view/post/ult_off 41t replace
