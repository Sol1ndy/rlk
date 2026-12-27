# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 별이 터진다
execute at @a[tag=player,limit=1] run playsound minecraft:entity.lightning_bolt.impact hostile @a[tag=player] ~ ~ ~ 0.9 1.1 0.3
execute at @a[tag=player,limit=1] run playsound minecraft:entity.firework_rocket.large_blast hostile @a[tag=player] ~ ~ ~ 0.8 0.9 0.27
execute at @a[tag=player,limit=1] run playsound minecraft:entity.generic.splash hostile @a[tag=player] ~ ~ ~ 0.6 0.7 0.2
