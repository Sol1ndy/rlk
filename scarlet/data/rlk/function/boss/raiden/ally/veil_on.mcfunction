# 바뀐 틱에만 쓴다: 쓸 때마다 도는 동작이 처음부터 다시 이어진다
execute if entity @s[tag=rlk_rd_vh] run return 0
tag @s add rlk_rd_vh
data modify entity @s view_range set value 0f
