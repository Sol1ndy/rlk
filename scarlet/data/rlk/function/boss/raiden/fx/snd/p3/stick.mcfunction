# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 칼이 원판에 꽂힌다
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit_ground hostile @a[tag=player] ~ ~ ~ 1.6 1 0.4
execute at @a[tag=player,limit=1] run playsound minecraft:block.copper.hit hostile @a[tag=player] ~ ~ ~ 1.6 0.8 0.4
execute at @a[tag=player,limit=1] run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 0.5 1 0.17
