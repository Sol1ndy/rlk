# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 빈손의 그녀를 마지막 한 칼이 벤다
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit hostile @a[tag=player] ~ ~ ~ 1.1 0.9 0.37
execute at @a[tag=player,limit=1] run playsound minecraft:entity.player.attack.sweep hostile @a[tag=player] ~ ~ ~ 1.1 0.7 0.37
execute at @a[tag=player,limit=1] run playsound minecraft:entity.player.attack.crit hostile @a[tag=player] ~ ~ ~ 1 0.7 0.33
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.throw hostile @a[tag=player] ~ ~ ~ 0.7 0.6 0.23
