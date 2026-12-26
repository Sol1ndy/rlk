# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
execute if score #rdfR tmp matches ..5 run function rlk:boss/raiden/fx/e/foot_0
execute if score #rdfR tmp matches 6..8 run function rlk:boss/raiden/fx/e/foot_1
execute if score #rdfR tmp matches 9.. run function rlk:boss/raiden/fx/e/foot_2
function rlk:boss/raiden/fx/e/born
