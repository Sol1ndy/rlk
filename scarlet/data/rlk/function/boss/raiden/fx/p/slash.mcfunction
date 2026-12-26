# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 지나가며 벤 자리: 날이 간 길을 따라 달린 밝은 가닥과 바깥으로 튀는 갈래. 벤 곳(플레이어의 가슴 높이)에서, 라이덴이 지나간 쪽을 보고 부른다. {a} = 날이 간 쪽(도, 정수. cut 과 같다). 5틱
$execute store result storage rlk:rdm fx.a float 0.01745329 run scoreboard players set #rdfA tmp $(a)
function rlk:boss/raiden/fx/e/slash with storage rlk:rdm fx
