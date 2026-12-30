# 문 앞에 섰다 (실행자 없음; flow/op/black/done). 소용돌이는 아직 돈다
# 싸움이 끝난 뒤(이야기 8): 검은 화면 아래에서 장면 i 로. 그 끝이 문을 연다(flow/op/done_i)
execute if score #flSy fl matches 8 run function rlk:field/door/reset
execute if score #flSy fl matches 8 run return run function rlk:story/go {s:"i"}
# 싸움에서 물러난 뒤: 화면이 걷히고 조작이 돌아온다
scoreboard players set #opT fl 0
scoreboard players set @a[tag=player] hudHold 0
function rlk:boss/scarlet/fx/hud/ovl {g:"black",in:0,hold:4,out:20}
