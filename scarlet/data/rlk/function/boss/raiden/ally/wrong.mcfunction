# 여기 있으면 안 되는가(@s = 표식, at 그 자리) -> 1, 아니면 실패: 플레이어에게서 너무 멀거나, 카메라를 가린 채로 몇 틱이 지났다
execute positioned ~ 201 ~ unless entity @e[tag=rlk_body,limit=1,distance=..4] run return 1
execute unless function rlk:boss/raiden/ally/lens_me run scoreboard players set #alL rdm 0
execute if function rlk:boss/raiden/ally/lens_me run scoreboard players add #alL rdm 1
execute if score #alL rdm matches 5.. run return run function rlk:boss/raiden/ally/swap
return fail
