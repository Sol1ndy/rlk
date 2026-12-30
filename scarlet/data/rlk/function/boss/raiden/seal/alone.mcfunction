# 장면 없이(@s = 몸, #ph 8): 장면이 끝난 것과 같은 자리를 만들고 이어 간다
execute unless score #ph rdm matches 8 run return 0
kill @e[type=minecraft:marker,tag=rlk_st_hr,limit=1]
kill @e[type=minecraft:item_display,tag=rlk_rd_wv]
function rlk:boss/raiden/ally/off
function rlk:boss/raiden/rig3/init
execute at @s run function rlk:boss/raiden/rig3/spawn
# 카메라가 보는 쪽부터 돌아가며 설 수 있는 곳
execute unless function rlk:boss/raiden/seal/far run function rlk:mboss/mv/face
execute at @e[tag=rlk_body,limit=1] positioned ~ 201 ~ facing entity @s feet rotated ~ 0 run function rlk:boss/raiden/seal/set
function rlk:boss/raiden/seal/begin
