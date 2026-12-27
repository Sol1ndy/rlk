# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 오프닝의 거대한 검기(반 너비 5.6칸). 칼 앞의 바닥에서, 가는 쪽을 보고 부른다(높이는 그림이 갖고 있다). 태그 rlk_rd_wv. 옮기는 일은 모듈이 tp 로 한다(한 틱에 한 번, 미끄러진다). 가르는 물은 스스로 튀긴다. kill 하면 없어진다. 90틱 뒤에는 스스로 사라진다
execute rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/wave
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
