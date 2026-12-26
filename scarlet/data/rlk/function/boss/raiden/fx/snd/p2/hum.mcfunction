# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 쉬는 동안 남은 북이 하나씩 낮게 운다(아주 작게)
execute at @a[tag=player,limit=1] run playsound minecraft:block.note_block.basedrum hostile @a[tag=player] ~ ~ ~ 0.3 0.6 0.1
execute at @a[tag=player,limit=1] run playsound minecraft:entity.ravager.step hostile @a[tag=player] ~ ~ ~ 0.12 0.7 0
