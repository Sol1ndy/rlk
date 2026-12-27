# 피해를 주지 않는 페이즈에 닿은 타격(@s = 몸): 늘어진 손을 자르고, 빈손의 그녀에게 닿으면 싸움이 끝난다
# 템페스트로 끝낼 때는 그 마지막 큰 베기가 끝낸다: 첫 검광에서 끝나면 무릎을 꿇는 그녀를 남은 검광이 가린다. 그때까지 #hitn 을 세워 두므로, 스킬이 끊기면 그 틱에 끝난다
execute if score #ph rdm matches 8 if score #id sk matches 8 if score #t sk matches ..63 run return 0
scoreboard players set #hitn rdm 0
execute if score #ph rdm matches 8 run return run function rlk:boss/raiden/end/start
execute if score #hng rdm matches 1 run function rlk:boss/raiden/fade/cut
