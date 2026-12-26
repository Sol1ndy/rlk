# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 안에서만 부른다
execute at @a[tag=player,limit=1] run playsound minecraft:block.note_block.basedrum hostile @a[tag=player] ~ ~ ~ 0.65 0.9 0.22
execute at @a[tag=player,limit=1] run playsound minecraft:entity.ravager.step hostile @a[tag=player] ~ ~ ~ 0.25 1.1 0
execute at @a[tag=player,limit=1] run playsound minecraft:entity.bee.sting hostile @a[tag=player] ~ ~ ~ 0.35 1.7 0.12
