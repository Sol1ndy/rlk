# @s = 효과 엔티티, at @s. cb = 남은 틱. 효과는 만들어진 틱에도 한 번 나이를 먹으므로(rlk:tick 의 fx/world 는 그 틱의 피격들 뒤),
# 만드는 쪽이 한 틱 더한 값으로 시작한다(작은 불꽃 4 · 경고 섬광 6). 퍼펙트 닷지의 조각(g/pd)은 여기서 나이만 먹고 사라진다
# 빛의 카드(퍼펙트 패링의 빛 · 번개, 홍련의 예고: tools/build_combat_fx.py)는 스스로 센다(g/x)
execute if entity @s[tag=rlk_cb_x] run return run function rlk:player/def/fx/g/x
scoreboard players remove @s cb 1
execute if score @s cb matches ..0 run return run kill @s
execute if entity @s[tag=rlk_cb_glint] run return run function rlk:player/def/fx/t_glint
execute if entity @s[tag=rlk_cb_spark] run return run function rlk:player/def/fx/t_spark
