# 홍련의 필살기(공간 참)가 건 화면 효과를 뺀다: 갈라진 화면(ult_a)과 떨어져 나가는 조각(ult_b, tools/post_fx/ult.py). 부르는 곳: 둘째 베기 때의 예약(조각이 다 떨어진 뒤,
# view/post/ult_b), 공격의 취소(p/ult/cancel), 연출 카메라(view/post/scene_in). 걸려 있지 않으면 아무 일도 없다
execute as @a[tag=player] run posteffect remove @s rlk:ult_a
execute as @a[tag=player] run posteffect remove @s rlk:ult_b
