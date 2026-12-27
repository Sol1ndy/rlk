# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 별의 한 줄: 부른 자리(플레이어의 자리)를 가운데로, 보는 쪽(라이덴이 간 쪽)으로 16칸. 물 위에 가늘게 남아 천천히 기어 다닌다(깜박이지 않는다). {i} = 몇 번째 줄(0 ~ 5). 태그 rlk_rd_st. 패턴의 틱이 v6(68)에 이르면 스스로 밝아진다. star 가 거두고, 패턴이 바뀌어도(#pt 가 첫 줄보다 이르다) 거둔다
$scoreboard players set #rdfN tmp $(i)
scoreboard players add #rdfN tmp 1
execute positioned ~ 201 ~ rotated ~ 0 run function rlk:boss/raiden/fx/e/p3/trace
schedule function rlk:boss/raiden/fx/e/world 1t replace
schedule function rlk:boss/raiden/fx/e/p3/clock 1t replace
