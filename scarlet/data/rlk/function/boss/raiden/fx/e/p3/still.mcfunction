# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 빛기둥과 그 소리를 거둔다(이미 거두었으면 할 일이 없다)
execute unless entity @e[type=minecraft:text_display,tag=rlk_rd_pl,limit=1] run return 0
kill @e[type=minecraft:text_display,tag=rlk_rd_pl]
stopsound @a[tag=player] hostile minecraft:entity.lightning_bolt.impact
stopsound @a[tag=player] hostile minecraft:entity.warden.sonic_charge
