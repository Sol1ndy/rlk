# FN-cam (12-24e): 장면 한가운데에서 없어진 카메라 {id:1|2} 를 실행 자리에 다시 만든다 (mboss/cam/av · hold). #mbCamN mb 1 은 모듈에게 알리는 값이다:
# 이 카메라를 놓은 지난 줄이 함께 사라졌다 (홍련: seq/<이름>/recam 이 두 틱 전부터의 카메라 줄을 다시 돌리고 0 으로 되돌린다).
$function rlk:mboss/cam/spawn_at {id:$(id)}
scoreboard players set #mbCamN mb 1
