# 퍼펙트 패링의 접점, 0틱: 빛(g/p_light: 화면을 가로지르는 빛의 줄, 별빛, 튀는 불티)과 무거운 쇳소리. 층마다의 음량은 12-24f 의 0.7배다(사용자 12-24: 「퍼펙트 패링 소리 -30%」;
# p3_at · p3_boom · p3_star · p3_shatter · p3_bolt 의 18층 모두: 어느 거리에서나 3.1 dB 작다). 소리(round W): 모루(파일 음량이 0.5 라 1.4 = 0.7, 1.6배 = 2.04 kHz 의 울림) + 철문을 치는 소리(낮은 몸통) + 삼지창 타격(날카로운 앞머리). 불꽃놀이 "반짝"은 파일의 터짐이 0.3초
# 뒤에 오므로 여기서 틀어 6틱(풀림)의 불꽃 줄기와 맞춘다. 음량 × 파일 음량이 1을 넘으면 커지지 않고 거리 감쇠만 줄어든다(카메라는 몸에서 4칸 뒤: client SoundEngine)
execute if score #btSm cb matches 1 run function rlk:player/def/fx/g/p_light_s
execute unless score #btSm cb matches 1 run function rlk:player/def/fx/g/p_light
playsound minecraft:block.anvil.land player @a[tag=player] ~ ~ ~ 1.4 1.6
playsound minecraft:entity.zombie.attack_iron_door player @a[tag=player] ~ ~ ~ 0.49 0.9
playsound minecraft:item.trident.hit player @a[tag=player] ~ ~ ~ 0.56 1.2
execute unless score #btSm cb matches 1 run playsound minecraft:entity.firework_rocket.twinkle player @a[tag=player] ~ ~ ~ 0.35 1.4
