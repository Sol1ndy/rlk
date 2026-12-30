# 둘이 함께 갈랐다(@s = 몸, 타격 다음 틱): 검기가 갈라지고 라이덴이 멀리서 휘청한다
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_split
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/p3/wave_split
execute if score #res rdm matches 3 run function rlk:boss/raiden/p/p3_seal/met/1
function rlk:boss/raiden/p3/opn/seal
# 퍼펙트 패링 하나는 스스로 한 칸을 깎는다: 모두 3칸
execute if score #res rdm matches 3 run function rlk:bal/hit {n:2}
