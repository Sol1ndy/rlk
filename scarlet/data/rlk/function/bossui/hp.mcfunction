# 자동 생성(tools/build_bossbar.py): 고치지 말고 생성기를 고칠 것
# 체력의 네모 수(#n)가 바뀜. 붉은 네모도 이 틱에 다시: 그 끝(#t)이 그대로여도 이제 흰 네모 밖으로 나온다
scoreboard players operation #hN bu = #n bu
scoreboard players set #hT bu -2
execute store result storage rlk:bu a.n int 1 run scoreboard players get #n bu
function rlk:bossui/hp_set with storage rlk:bu a
