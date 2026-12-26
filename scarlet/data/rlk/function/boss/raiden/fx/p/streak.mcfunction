# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 몸이 지나간 길의 가로 번개. {l} = 길이(10분의 1칸). 떠난 자리의 바닥에서, 간 쪽을 보고 부른다(높이 1.1칸은 여기서 더한다). 떠난 쪽부터 사라진다. 플레이어를 지나가는 길(api.DASH)이면 플레이어에게서 멎는다. 6틱
$execute store result storage rlk:rdm fx.l float 0.1 run scoreboard players set #rdfR tmp $(l)
function rlk:boss/raiden/fx/e/streak with storage rlk:rdm fx
