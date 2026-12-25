# 퍼펙트 패링이 풀리는 6틱(접점): 별빛이 깨져 불티가 날아간다(대부분은 그림 g/x/sparks, 여기서는 사그라드는 금빛 알갱이 몇 개: 십자 · 불꽃 모양이 보이는 입자는 쓰지 않는다). 풀림의 강세(round W): 모루(1.6배) +
# 삼지창 "칭" + 유리 + 낮은 "딩"(1.98 kHz); 0틱에 튼 불꽃놀이의 터짐이 이 틱에 겹친다
particle minecraft:dust{color:[1.0,0.74,0.26],scale:0.5} ~ ~ ~ 0.32 0.28 0.32 0 12 force @a[tag=player]
playsound minecraft:block.anvil.land player @a[tag=player] ~ ~ ~ 0.84 1.6
playsound minecraft:item.trident.hit_ground player @a[tag=player] ~ ~ ~ 0.7 1.2
playsound minecraft:block.glass.break player @a[tag=player] ~ ~ ~ 0.35 1.5
playsound minecraft:entity.arrow.hit_player player @a[tag=player] ~ ~ ~ 0.35 0.78
