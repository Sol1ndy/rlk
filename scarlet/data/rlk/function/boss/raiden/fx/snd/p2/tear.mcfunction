# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 가죽이 찢어진다
execute at @a[tag=player,limit=1] run playsound minecraft:entity.painting.break hostile @a[tag=player] ~ ~ ~ 0.8 0.65 0.27
execute at @a[tag=player,limit=1] run playsound minecraft:item.axe.strip hostile @a[tag=player] ~ ~ ~ 0.9 0.7 0.3
execute at @a[tag=player,limit=1] run playsound minecraft:block.cobweb.break hostile @a[tag=player] ~ ~ ~ 0.7 0.7 0.23
