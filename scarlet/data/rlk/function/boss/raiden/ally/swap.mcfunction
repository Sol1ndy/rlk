# 플레이어가 그녀의 앞을 가로질러 갔다: 이제 다른 쪽이 그의 뒤쪽이다. 거기로 따라간다
scoreboard players set #alL rdm 0
execute if score #alR rdm matches 1 run return run function rlk:boss/raiden/ally/swap_r
scoreboard players set #alR rdm 1
return 1
