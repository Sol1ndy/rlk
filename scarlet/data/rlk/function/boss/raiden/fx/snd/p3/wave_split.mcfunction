# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 검기가 갈라진다
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.return hostile @a[tag=player] ~ ~ ~ 0.7 0.8 0.23
execute at @a[tag=player,limit=1] run playsound minecraft:entity.generic.splash hostile @a[tag=player] ~ ~ ~ 1 0.8 0.33
execute at @a[tag=player,limit=1] run playsound minecraft:entity.player.splash.high_speed hostile @a[tag=player] ~ ~ ~ 0.85 0.8 0.28
