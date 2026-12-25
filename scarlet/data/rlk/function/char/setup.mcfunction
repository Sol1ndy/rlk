# 지금 입은 스킨의 값을 준비한다 (load 에서 호출: #skin opt 를 정한 뒤). 예전 판이 월드에 남긴 것(캐릭터 등록부 · 배우의 부품 자리)은 지운다
data remove storage rlk:chars registry
data remove storage rlk:cine sp
function rlk:char/load_cur
