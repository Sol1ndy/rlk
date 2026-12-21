# (매크로 cx cy cz ro n) 공터에서 ro 넘게 벗어난 추격 몹(밀려 배리어 띠 너머로 간 것 등)을 공터 가운데 바닥으로 되돌린다(못 잡는 몹 때문에
# 공터를 못 깨는 일이 없게). 움직이지 않는 수련 검객은 해당 없음
$execute in minecraft:overworld positioned $(cx) $(cy) $(cz) as @e[tag=rlk_fl_ch,tag=rlk_fl_z$(n)] unless entity @s[distance=..$(ro)] run tp @s $(cx) $(cy) $(cz)
