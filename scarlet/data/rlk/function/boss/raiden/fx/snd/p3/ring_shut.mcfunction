# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 열두 개가 함께 닫힌다
execute at @a[tag=player,limit=1] run playsound minecraft:entity.breeze.wind_burst hostile @a[tag=player] ~ ~ ~ 0.7 1.1 0.23
execute at @a[tag=player,limit=1] run playsound minecraft:block.vault.close_shutter hostile @a[tag=player] ~ ~ ~ 0.8 0.8 0.27
execute at @a[tag=player,limit=1] run playsound minecraft:block.respawn_anchor.deplete hostile @a[tag=player] ~ ~ ~ 0.35 1.3 0.12
