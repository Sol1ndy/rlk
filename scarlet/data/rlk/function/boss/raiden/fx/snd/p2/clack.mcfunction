# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 두 북채를 맞부딪친다(딱): 벼락의 박
execute at @a[tag=player,limit=1] run playsound minecraft:block.note_block.hat hostile @a[tag=player] ~ ~ ~ 0.9 0.8 0.3
execute at @a[tag=player,limit=1] run playsound minecraft:block.nether_wood.hit hostile @a[tag=player] ~ ~ ~ 0.9 2 0.3
execute at @a[tag=player,limit=1] run playsound minecraft:block.wood.hit hostile @a[tag=player] ~ ~ ~ 0.9 2 0.3
