# 끊긴 패턴이 남긴 것(@s = 몸, core/pat/cut): 소용돌이에서 나온 팔, 날아가던 칼과 검기, 홍련이 하던 막기
function rlk:boss/raiden/rig3/arm/clear
scoreboard players set #cgt rdm 0
scoreboard players set #fly rdm 0
kill @e[type=minecraft:item_display,tag=rlk_rd_wv]
execute if score #sld rdm matches 1 run function rlk:boss/raiden/ally/cut
