# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 한 바퀴를 다 막았다(낮은 종 하나)
execute at @a[tag=player,limit=1] run playsound minecraft:block.anvil.land hostile @a[tag=player] ~ ~ ~ 0.5 0.5 0.17
execute at @a[tag=player,limit=1] run playsound minecraft:block.heavy_core.place hostile @a[tag=player] ~ ~ ~ 1 0.5 0.33
execute at @a[tag=player,limit=1] run playsound minecraft:item.trident.hit_ground hostile @a[tag=player] ~ ~ ~ 0.5 0.6 0.17
