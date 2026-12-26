# 길에서 배우는 조작의 표 (flow/init). 수업마다 한 줄, 1 ~ 9 의 차례(맨 앞의 0 번째는 쓰지 않는다):
#   1 걷기(장면 b 가 끝난 길) / 공터 1: 2 평타 네 번을 잇기 · 3 베타 스킬 / 공터 2: 4 퍼펙트 패링 · 5 베타 스킬의 추가타 / 공터 3: 6 퍼펙트 닷지 · 7 버스트 스킬 / 공터 4: 8 그로기 · 9 빠르게 일어나기
# 지금은 모두 빈 줄이다. 빈 줄의 수업은 아무 일도 하지 않는다(글 · 키 그림 · 에너지 없음).
# 채우는 법: 대사를 tools/talk/story.py 에 넣어 줄 번호를 받고(함수 view/talk/l/<번호>), 여기 그 수업의 {} 를 {l:<번호>} 로 바꾼다. 3 · 5 는 베타, 7 은 버스트 에너지를 그 수업 동안 채워 준다(flow/ls/watch).
data modify storage rlk:flow ls set value [{},{},{},{},{},{},{},{},{},{}]
execute store success score #lsAny fl if data storage rlk:flow ls[].l
