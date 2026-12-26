# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 갑주가 번개가 되어 하늘로 돌아간다: 갑주를 불러온 번개 기둥(장면 c)의 소리
execute at @a[tag=player,limit=1] run playsound minecraft:entity.lightning_bolt.impact hostile @a[tag=player] ~ ~ ~ 1 0.8 0.33
execute at @a[tag=player,limit=1] run playsound minecraft:entity.lightning_bolt.thunder hostile @a[tag=player] ~ ~ ~ 0.8 1.1 0.27
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.thunder hostile @a[tag=player] ~ ~ ~ 0.7 0.9 0.23
