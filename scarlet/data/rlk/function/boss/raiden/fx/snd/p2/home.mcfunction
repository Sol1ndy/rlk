# tools/build_raiden_fx.py 가 만든다: 고칠 때는 생성기를 고친다.
# 번개가 북으로 튕겨 간다: 짧은 전기 소리와, 두 틱 뒤에 북이 우는 소리
playsound minecraft:entity.firework_rocket.blast hostile @a[tag=player] ~ ~ ~ 0.4 1.6 0.13
playsound minecraft:block.redstone_torch.burnout hostile @a[tag=player] ~ ~ ~ 0.2 1.6 0
schedule function rlk:boss/raiden/fx/e/p2/home_hum 2t replace
