# 장면 h(마지막 결투)가 검은 화면에서 끝났다 (실행자 없음; 엔진의 story/h/fin): 싸움을 접고 그 아래에서 문 앞으로(boss/raiden/core/over → flow/door/won). 시험의 싸움이면 돌아온 자리에서 화면이 걷힌다
execute if score #mbTest mb matches 1 run function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:4,out:20}
function rlk:boss/raiden/core/over
