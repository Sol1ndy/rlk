# 퍼펙트로 막은 검기가 둘로 갈라진다(@s = 몸, 타격 다음 틱): 다시 오지 않고, 멀리서 휘청한다
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/snd/p3/wave_split
execute at @e[type=minecraft:marker,tag=rlk_rd_fl,limit=1] run function rlk:boss/raiden/fx/p3/wave_split
scoreboard players set #fvo rdm 1
function rlk:boss/raiden/p3/opn/five
# 퍼펙트 패링 하나는 스스로 한 칸을 깎는다: 모두 3칸. 여기서 그로기가 시작되면 빈틈은 그것이 끊는다
function rlk:bal/hit {n:2}
