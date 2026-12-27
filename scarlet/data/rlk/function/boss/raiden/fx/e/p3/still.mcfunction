# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 검기의 앞: 아무것도 없다. 아무 소리도 없다
kill @e[type=minecraft:text_display,tag=rlk_rd_pl]
stopsound @a[tag=player] hostile minecraft:entity.lightning_bolt.impact
stopsound @a[tag=player] hostile minecraft:entity.warden.sonic_charge
