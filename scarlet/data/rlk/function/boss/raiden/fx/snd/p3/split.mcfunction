# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 원판이 갈라진다
execute at @a[tag=player,limit=1] run playsound minecraft:block.copper.break hostile @a[tag=player] ~ ~ ~ 2 0.6 0.4
execute at @a[tag=player,limit=1] run playsound minecraft:block.heavy_core.break hostile @a[tag=player] ~ ~ ~ 2 0.8 0.4
execute at @a[tag=player,limit=1] run playsound minecraft:item.shield.break hostile @a[tag=player] ~ ~ ~ 1 0.8 0.33
execute at @a[tag=player,limit=1] run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 1.6 1.6 0.4
