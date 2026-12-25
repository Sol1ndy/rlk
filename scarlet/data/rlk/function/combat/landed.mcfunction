# 평타가 적에게 들어간 틱 (@s = 플레이어, at 몸; combat/strike 에서 #hitLanded 1): 소리와 히트 스톱(아바타의 동작이 1틱, 4타는 2틱 멈춘다 —
# 앞으로 나가던 걸음도 자세와 함께 선다(combat/lunge_tick). 다음 타의 간격 atkCD 는 멈추지 않으므로 다음 타는 늦어지지 않는다)
execute unless score #k25 snd matches 1 run function rlk:snd/f25
execute unless score #k26 snd matches 1 run function rlk:snd/f26
execute if score #crit tmp matches 1 unless score #k27 snd matches 1 run function rlk:snd/f27
execute if score @s atkStep matches 3 run playsound minecraft:entity.player.attack.strong player @a[tag=player] ~ ~1 ~ 0.7 0.75
execute if score @s pmClip matches 1..4 run scoreboard players set @s pmHs 1
execute if score @s pmClip matches 4 run scoreboard players set @s pmHs 2
# 베타 에너지: 2타와 4타(사용자 12-23: 「일반공격의 2타와 4타 적중 시 각각 1개」). 극한에서는 4타만(#en2 opt 0: diff/apply)
execute if score @s atkStep matches 1 unless score #en2 opt matches 0 run function rlk:player/en/hit
execute if score @s atkStep matches 3 run function rlk:player/en/hit
function rlk:combat/on_hit
