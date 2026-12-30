# 꽃잎으로 옮겨 선다(@s = 표식, at 그 자리): 설 자리가 있으면 거기에 바로 내려서고, 없으면 사라진다
execute unless function rlk:boss/raiden/ally/home run return run function rlk:boss/raiden/ally/to/out
scoreboard players set #alG rdm 0
execute positioned ~ ~1.1 ~ run function rlk:boss/raiden/fx/snd/p3/ally_out
function rlk:boss/raiden/ally/petals
function rlk:boss/raiden/ally/to/in
