# 설 자리 -> 1(표식 TO, #alS), 아니면 실패
execute if score #alR rdm matches 1 if function rlk:boss/raiden/ally/left run return run function rlk:boss/raiden/ally/home_l
execute if function rlk:boss/raiden/ally/seen run return run function rlk:boss/raiden/ally/home_r
execute if function rlk:boss/raiden/ally/left run return run function rlk:boss/raiden/ally/home_l
return run function rlk:boss/raiden/ally/edge
