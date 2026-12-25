# 바로 없앤다(장면의 끝 · 취소 · 카메라를 놓을 때). 없으면 아무 일도 없다. 다 찬 뒤의 번쩍임은 두면 watch 가 끝에 없앤다
execute if score #spS sk matches 1..4 run function rlk:view/skip/hide
execute if score #spS sk matches 6 run function rlk:view/skip/hide
