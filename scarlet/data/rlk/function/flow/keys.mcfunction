# 키 설정 안내 (@s = 플레이어; flow/on_join 이 첫 공터를 깰 때까지 들어올 때마다, 시험 /function rlk:flow/keys): flow/text 의 keys. 없으면 아무것도 하지
# 않는다(#flKey 도 그대로: 글을 넣은 판으로 바꾸면 더 나아간 월드에서도 한 번 뜬다). 닷지 = 바닐라 「선택한 아이템 떨어뜨리기」 키, 버스트 = 「웅크리기」 키라 키
# 설정에서 옮겨야 왼쪽 Shift · 왼쪽 Alt 로 쓸 수 있다. 막기 · 패링 = 「점프」 키를 F 로(「다른 손과 아이템 맞바꾸기」도 F 그대로), 점프 · 건너뛰기 =
# 「달리기」 키를 스페이스로(README 11.8. 옮기지 않아도 패링은 된다). 서버는 키 설정을 읽거나 바꾸지 못한다
execute unless data storage rlk:flow txt.keys run return 0
scoreboard players set #flKey fl 1
tellraw @s {nbt:"txt.keys",storage:"rlk:flow",interpret:true}
