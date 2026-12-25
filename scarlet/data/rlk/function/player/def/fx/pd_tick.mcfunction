# 퍼펙트 닷지의 모습, 실제 틱마다 한 번 (#btA cb = 틱; 0틱은 player/def/beat/start_d, 그 뒤는 beat/d/clock). 되돌리는 곳은 fx/pd_off.
#  0 화면이 한 프레임에 어두운 잿빛(view/post/pdodge: 10 ~ 14틱에 스스로 밝아진다) · 몸이 진홍(char/motion/beat/tint_on) · 조각이 터짐 · 낮은 붐과 늘어지는 바람
#  2 가늘게 부는 소리 → 9 다시 빨라지는 바람 → 12 진홍이 발부터 떠남(tint_out) → 14 착지(넘는 동작 pmClip 12 가 끊기지 않았을 때만) → 17 몸이 제 것 → 22 마지막 실과 불티(제 나이로 사라진다)
# 조각(g/pd: tools/combat_fx_debris.py)은 몸이 지나는 자리에서 카메라가 보는 쪽을 앞으로 하고 만든다
execute if score #btA cb matches 0 run function rlk:player/def/fx/pd_on
execute at @e[tag=rlk_body,limit=1] rotated as @a[tag=player,limit=1] rotated ~ 0 run function rlk:player/def/fx/g/pd
execute if score #btA cb matches 2 at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.breeze.idle_air player @a[tag=player] ~ ~ ~ 0.3 1.15
execute if score #btA cb matches 9 at @e[tag=rlk_body,limit=1] run playsound minecraft:item.trident.riptide_2 player @a[tag=player] ~ ~ ~ 0.7 1.5
execute if score #btA cb matches 12 as @a[tag=player,limit=1] run function rlk:char/motion/beat/tint_out
execute if score #btA cb matches 14 if entity @a[tag=player,scores={pmClip=12},limit=1] at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.breeze.land player @a[tag=player] ~ ~ ~ 0.8 1.2
execute if score #btA cb matches 14 if entity @a[tag=player,scores={pmClip=12},limit=1] at @e[tag=rlk_body,limit=1] run playsound minecraft:entity.player.small_fall player @a[tag=player] ~ ~ ~ 0.3 0.9
execute if score #btA cb matches 17 as @a[tag=player,limit=1] run function rlk:char/motion/beat/tint_off
