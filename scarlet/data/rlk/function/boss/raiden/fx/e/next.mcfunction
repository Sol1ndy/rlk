# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# @s = 번개 한 장: 다음 모습을 덮어쓰고 그 틱을 적는다. 이번 틱에 부른 것은 점수가 −1 이다: 처음 모습의 틱만 적는다
execute unless score @s rdm matches -1 run data modify entity @s {} merge from entity @s data.n
execute store result score @s rdm run data get entity @s data.w
